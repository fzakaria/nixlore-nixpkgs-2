From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 2022.10.14.1 -> 2022.11.14
Date: Mon, 28 Nov 2022 12:20:43 +0000
Message-ID: <202265.rc1033475122@nixpkgs.nixlore.dev>
In-Reply-To: <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
References: <202265@nixpkgs.nixlore.dev> <202265.patch.0e598024620a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202265#discussion_r1033475122
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -0,0 +1,101 @@
> [...]
> +, extraPkgs ? pkgs: [ ]
> +, extraLibraries ? pkgs: [ ]
> +}:
> +
> +let fhsEnv = {
> +  targetPkgs = pkgs: with pkgs; [
> +    bottles-unwrapped
> +    vkbasalt

So just by having it in the fhsEnv like this doesn't work?
