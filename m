From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update vim plugins
Date: Wed, 27 Sep 2023 17:46:09 +0000
Message-ID: <257125.rc1338985435@nixpkgs.nixlore.dev>
In-Reply-To: <257125.patch.1bb08937f0b2@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev> <257125.patch.1bb08937f0b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125#discussion_r1338985435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -165,6 +165,19 @@ self: super: {
>      meta.homepage = "https://github.com/sblumentritt/bitbake.vim/";
>    };
>  
> +  # The GitHub repository returns 404, which breaks the update script
> +  vim-pony = buildVimPluginFrom2Nix {

@figsoda  shouldn't we print a warning too to mention it has gone out of fashion ?
