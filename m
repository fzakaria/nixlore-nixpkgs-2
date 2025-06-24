From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Tue, 24 Jun 2025 19:00:00 +0000
Message-ID: <230775.rc2164701034@nixpkgs.nixlore.dev>
In-Reply-To: <230775.rc2148874235@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev> <230775.rc2148874235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#discussion_r2164701034
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -2,44 +2,52 @@
> [...]
>  stdenv.mkDerivation rec {
>    pname = "obs-backgroundremoval";
> -  version = "0.5.16";
> +  version = "1.1.13";
>  
>    src = fetchFromGitHub {
> -    owner = "royshil";
> +    owner = "occ-ai";

I think I remember the repository at one point being owned by @occ-ai, and it has since transferred ownership back to @royshil
