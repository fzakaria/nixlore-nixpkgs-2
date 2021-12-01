From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: provide default value for python3Env
Date: Wed, 01 Dec 2021 08:35:43 +0000
Message-ID: <147241.rc759959262@nixpkgs.nixlore.dev>
In-Reply-To: <147241.rc757448040@nixpkgs.nixlore.dev>
References: <147241@nixpkgs.nixlore.dev> <147241.rc757448040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147241#discussion_r759959262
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

@SuperSandro2000  I have kept the boolean but used a sane default value for python3Env as @teto has suggested
