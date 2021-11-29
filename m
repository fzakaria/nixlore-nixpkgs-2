From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stig: fix build
Date: Mon, 29 Nov 2021 07:40:12 +0000
Message-ID: <147806.rc758099790@nixpkgs.nixlore.dev>
In-Reply-To: <147806.patch.77e9c5d38c1a@nixpkgs.nixlore.dev>
References: <147806@nixpkgs.nixlore.dev> <147806.patch.77e9c5d38c1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147806#discussion_r758099790
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/stig/default.nix b/pkgs/applications/networking/p2p/stig/default.nix
> @@ -44,6 +44,8 @@ python3Packages.buildPythonApplication rec {
>      "--deselect=tests/client_test/ttypes_test.py::TestTimestamp::test_string__month_day_hour_minute_second"

Could you check while at it if the other tests disabled should stay disabled? Please. For example there's a test disabled which a comment above it indicates it fails on Darwin, but it's disabled for linux as well.
