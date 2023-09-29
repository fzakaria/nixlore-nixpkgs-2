From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.05] teams: mark as insecure (linux)
Date: Fri, 29 Sep 2023 11:52:30 +0000
Message-ID: <257994.rc1341271263@nixpkgs.nixlore.dev>
In-Reply-To: <257994.patch.6d2c5cc62e23@nixpkgs.nixlore.dev>
References: <257994@nixpkgs.nixlore.dev> <257994.patch.6d2c5cc62e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257994#discussion_r1341271263
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams/default.nix b/pkgs/applications/networking/instant-messengers/teams/default.nix
> @@ -39,6 +39,13 @@ let
>      license = licenses.unfree;
>      maintainers = with maintainers; [ liff tricktron ];
>      platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];

Those CVEs are Linux-only?
