From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maa-assistant-arknights: init at 5.2.0, maa-cli: init at 0.4.4
Date: Sun, 15 Oct 2023 15:19:28 +0000
Message-ID: <254916.rc1359896548@nixpkgs.nixlore.dev>
In-Reply-To: <254916@nixpkgs.nixlore.dev>
References: <254916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254916#discussion_r1359896548
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/MaaAssistantArknights/package.nix b/pkgs/by-name/ma/MaaAssistantArknights/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +, maaVersion ? "4.23.3"
> +, maaSourceHash ? "sha256-A41kk1Xg9c/QZHOhyakcBULzsNTrsfnGYZ0df+MKWfc="
> +, }:
> +
> +let
> +
> +  fastdeploy = stdenv.mkDerivation rec {
> +

Is It a good idea to also expose these two packages?
