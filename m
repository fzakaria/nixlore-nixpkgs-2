From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: provide default value for python3Env
Date: Fri, 26 Nov 2021 12:22:41 +0000
Message-ID: <147241.rc757458769@nixpkgs.nixlore.dev>
In-Reply-To: <147241.rc757448040@nixpkgs.nixlore.dev>
References: <147241@nixpkgs.nixlore.dev> <147241.rc757448040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147241#discussion_r757458769
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
> @@ -17,7 +17,7 @@ let
>      , wrapperArgs ? []
>      , manifestRc ? null
>      , withPython2 ? false
> -    , withPython3 ? true,  python3Env ? null

But it's an optional feature, isn't it? My understanding is that you can provide `python3Env` to have Python plus some extra modules available. If I don't provide one, it uses the default one? Otherwise I guess the default value of python3Env should be `python3` instead of `null`?
