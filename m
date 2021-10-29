From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faas-cli: init at 0.13.13
Date: Fri, 29 Oct 2021 09:57:21 +0000
Message-ID: <137102.rc739099662@nixpkgs.nixlore.dev>
In-Reply-To: <137102.rc734065069@nixpkgs.nixlore.dev>
References: <137102@nixpkgs.nixlore.dev> <137102.rc734065069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137102#discussion_r739099662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/faas-cli/default.nix b/pkgs/development/tools/faas-cli/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "0.13.13";
> +  rev = "72816d486cf76c3089b915dfb0b66b85cf096634";
> +  platform = faasPlatform stdenv.targetPlatform;
> +
> +  src = fetchFromGitHub {
> +    owner = "openfaas";
> +    repo = "faas-cli";
> +    rev = version;

Yeah, you are right. Not sure why I wrote this.
