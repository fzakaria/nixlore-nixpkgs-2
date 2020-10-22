From: "wbadart" <wbadart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.neuron-vim: ihsanturk/neuron.vim -> fiatjaf/neuron.vim
Date: Thu, 22 Oct 2020 14:59:52 +0000
Message-ID: <101385.rc510233354@nixpkgs.nixlore.dev>
In-Reply-To: <101385.rc510226787@nixpkgs.nixlore.dev>
References: <101385@nixpkgs.nixlore.dev> <101385.rc510226787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101385#discussion_r510233354
X-GitHub-Login: wbadart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
> @@ -157,7 +157,6 @@ iamcco/coc-vimlsp
>  ianks/vim-tsx
>  idanarye/vim-merginal
>  idris-hackers/idris-vim
> -ihsanturk/neuron.vim

That's the original plugin. I figured since it's no longer maintained, we could take it out and replace it with the new one. Not sure how to resolve the naming conflict if we should actually be keeping both.
