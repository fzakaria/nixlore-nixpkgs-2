From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmediathekview: 2019-01-06 -> 0.2.1
Date: Sat, 08 May 2021 12:12:04 +0000
Message-ID: <122185.rc628743497@nixpkgs.nixlore.dev>
In-Reply-To: <122185.patch.4a214a74ce61@nixpkgs.nixlore.dev>
References: <122185@nixpkgs.nixlore.dev> <122185.patch.4a214a74ce61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122185#discussion_r628743497
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/qmediathekview/default.nix b/pkgs/applications/video/qmediathekview/default.nix
> @@ -1,13 +1,23 @@
> [...]
> +, mkDerivation
> +, fetchFromGitHub
> +, boost
> +, qtbase
> +, xz
> +, pkg-config
> +, qmake
> +, qttools

Please remove unused `qttools`
