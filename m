From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Fri, 03 Mar 2023 17:37:38 +0000
Message-ID: <205299.rc1124804812@nixpkgs.nixlore.dev>
In-Reply-To: <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1124804812
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -144,5 +163,6 @@ stdenv.mkDerivation rec {
>      license = licenses.mit;
>      platforms = [ "x86_64-linux" "aarch64-linux" ];
>      maintainers = with maintainers; [ gebner linsui ];
> +    broken = stdenv.isAarch64;

We should add a short comment why it is marked broken.
