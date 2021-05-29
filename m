From: "yaymukund" <yaymukund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovimUtils: pass plugin config with plugin
Date: Sat, 29 May 2021 09:51:16 +0000
Message-ID: <120445.c850806154@nixpkgs.nixlore.dev>
In-Reply-To: <120445@nixpkgs.nixlore.dev>
References: <120445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-850806154
X-GitHub-Login: yaymukund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 [said](https://github.com/NixOS/nixpkgs/pull/120445#issuecomment-849983430):
> I think this also broke my configuration (plugins an custom rc are missing) which uses the standard `neovim.override` and still works with [4aa2e32](https://github.com/NixOS/nixpkgs/commit/4aa2e32246c6b9d765191baba60969a27d484ccf).
> 
> ```nix
> neovim.override {
>   configure = {
>     packages.foo.start = [ vimPlugins.ale ];
>     customRC = ''
>       :help ale
>     '';
>   };
> }
> ```

This is the shape of my neovim configuration as well. (I'm pretty sure I actually copied it from your dotfiles on GitHub! :smile: ) Is there a way to get the correct behavior in ~nightly~ unstable within Nix, or should we be moving our configs out of Nix temporarily or switching to stable?

Thanks everyone for your work.

Edit: s/nightly/unstable/
