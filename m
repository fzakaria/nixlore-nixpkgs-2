From: "messemar" <messemar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: add ASIX ax99100 out of tree kernel module
Date: Wed, 22 Jun 2022 08:59:52 +0000
Message-ID: <178547.rc903477930@nixpkgs.nixlore.dev>
In-Reply-To: <178547.rc903466849@nixpkgs.nixlore.dev>
References: <178547@nixpkgs.nixlore.dev> <178547.rc903466849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178547#discussion_r903477930
X-GitHub-Login: messemar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ax99100/default.nix b/pkgs/os-specific/linux/ax99100/default.nix
> @@ -0,0 +1,28 @@
> +{ kernel, stdenv, kmod, lib }:
> +stdenv.mkDerivation
> +{
> +  pname = "ax99100";
> +  version = "1.8.0";
> +  nativeBuildInputs = [ kmod ] ++ kernel.moduleBuildDependencies;
> +  src = builtins.fetchTarball {

Ah, nice!

Thanks for the quick answer.
