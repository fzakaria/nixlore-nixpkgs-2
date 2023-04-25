From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Tue, 25 Apr 2023 06:17:13 +0000
Message-ID: <227914.rc1176050155@nixpkgs.nixlore.dev>
In-Reply-To: <227914.rc1175010172@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev> <227914.rc1175010172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#discussion_r1176050155
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix b/pkgs/os-specific/linux/trusting-trust/stage0-posix/hex0.nix
> @@ -0,0 +1,14 @@
> +{ runBareCommand
> +, system
> +, bootstrap-seeds-src
> +}:
> +let
> +  throwSystem = throw "Unsupported system: ${system}";

What would be the best way to get the `system` value?
