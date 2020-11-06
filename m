From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neuron-vim: ihsanturk/neuron.vim -> fiatjaf/neuron.vim
Date: Fri, 06 Nov 2020 18:11:39 +0000
Message-ID: <101385.rc518920803@nixpkgs.nixlore.dev>
In-Reply-To: <101385.patch.f767fd39c0ec@nixpkgs.nixlore.dev>
References: <101385@nixpkgs.nixlore.dev> <101385.patch.f767fd39c0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101385#discussion_r518920803
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/generated.nix b/pkgs/misc/vim-plugins/generated.nix
> @@ -2472,14 +2472,14 @@ let
> [...]
> +    version = "2020-10-29";
>      src = fetchFromGitHub {
> -      owner = "ihsanturk";
> +      owner = "fiatjaf";
>        repo = "neuron.vim";
> -      rev = "07521a3ef2940bd726e7b4d50b82e46898e686cc";
> -      sha256 = "0myadiy6y2p73lhdzk2w55whg4i5rs004jaw1m21cz0dk8k8ibn2";
> +      rev = "2b4321bf12a4d0b589cd8c26aabb7e31311dab26";

Could you pick the latest rev (if it's not too much work)? There was a nice fix 2 days ago.
