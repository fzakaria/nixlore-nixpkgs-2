From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: fix build
Date: Mon, 29 Nov 2021 09:57:43 +0000
Message-ID: <147806.rc758198113@nixpkgs.nixlore.dev>
In-Reply-To: <147806.rc758099790@nixpkgs.nixlore.dev>
References: <147806@nixpkgs.nixlore.dev> <147806.rc758099790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147806#discussion_r758198113
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -44,6 +44,8 @@ python3Packages.buildPythonApplication rec {
>      "--deselect=tests/client_test/ttypes_test.py::TestTimestamp::test_string__month_day_hour_minute_second"

Test works for me on Linux, I've moved it to the Darwin list: https://github.com/NixOS/nixpkgs/pull/147833
