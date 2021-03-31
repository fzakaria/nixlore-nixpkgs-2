From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Miscellaneous metadata updates
Date: Wed, 31 Mar 2021 21:50:23 +0000
Message-ID: <118172.rc605243516@nixpkgs.nixlore.dev>
In-Reply-To: <118172.patch.f778e4708b56@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev> <118172.patch.f778e4708b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172#discussion_r605243516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vifm/default.nix b/pkgs/applications/misc/vifm/default.nix
> @@ -40,5 +40,6 @@ in stdenv.mkDerivation rec {
>      homepage = "https://vifm.info/";
>      inherit version;
>      updateWalker = true;
> +    changelog = "https://raw.githubusercontent.com/vifm/vifm/v${version}/ChangeLog";

Please link github.com.
