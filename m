From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update vim plugins
Date: Thu, 28 Sep 2023 21:19:32 +0000
Message-ID: <257125.rc1340678385@nixpkgs.nixlore.dev>
In-Reply-To: <257125.rc1338985435@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev> <257125.rc1338985435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125#discussion_r1340678385
X-GitHub-Login: figsoda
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

That's probably better in the long run. My intention is to have a non-controversial 0-rebuilds solution that we can look back on in the future, to either deprecate/remove or maybe add back if there is a fork or if the repo was restored.
