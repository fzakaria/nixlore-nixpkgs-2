From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protege: init at 5.5.0
Date: Wed, 09 Dec 2020 20:04:39 +0000
Message-ID: <97365.rc539608500@nixpkgs.nixlore.dev>
In-Reply-To: <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
References: <97365@nixpkgs.nixlore.dev> <97365.patch.ffcea2fdfbd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97365#discussion_r539608500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/protege/default.nix b/pkgs/applications/science/logic/protege/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, iconConvTools
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "protege";
> +  version = "5.5.0";
> +
> +  src = fetchzip {

I'm not absolutely against using this zip file, but there's a new part of the manual explaining how to build maven projects in nixpkgs from source:

https://nixos.org/manual/nixpkgs/unstable/#maven

Could you please give it a try?
