From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] os-specific/linux: replace name with pname&version
Date: Sat, 28 Aug 2021 20:44:55 +0000
Message-ID: <135921.rc697916107@nixpkgs.nixlore.dev>
In-Reply-To: <135921.patch.540499bf10a4@nixpkgs.nixlore.dev>
References: <135921@nixpkgs.nixlore.dev> <135921.patch.540499bf10a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135921#discussion_r697916107
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/afuse/default.nix b/pkgs/os-specific/linux/afuse/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  
> -stdenv.mkDerivation {
> -  name = "afuse-0.4.1";
> +stdenv.mkDerivation rec {
> +  pname = "afuse";
> +  version = "0.4.1";
>  
>    src = fetchurl {

Look like this predates `fetchFromGithHub`
