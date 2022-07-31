From: "WhyNotHugo" <WhyNotHugo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hare-vim: init at 2022-07-02
Date: Sun, 31 Jul 2022 20:23:19 +0000
Message-ID: <181246.rc934034975@nixpkgs.nixlore.dev>
In-Reply-To: <181246.rc920314266@nixpkgs.nixlore.dev>
References: <181246@nixpkgs.nixlore.dev> <181246.rc920314266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181246#discussion_r934034975
X-GitHub-Login: WhyNotHugo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3346,6 +3346,17 @@ final: prev:
> [...]
> +  hare-vim = buildVimPluginFrom2Nix {
> +    pname = "hare.vim";
> +    version = "2022-07-02";
> +    src = fetchgit {
> +            url = "https://git.sr.ht/~sircmpwn/hare.vim";
> +            rev = "5c758cdbbabd6e4ba92bced9428cd1fa4212f003";
> +            sha256 = "0l1q9x1n30h32zfnd2krg3frywydfmb8ic05619pylamnyh4w918";
> +        };

Honestly, I prefer seeing the URL here. It's easy to copy-paste to find upstream. Using `fetchFromSourceHut` obfuscates the URL a lot.
