From: "wsdjeg" <wsdjeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacevim: init at v1.5.0
Date: Sun, 19 Jul 2020 01:51:37 +0000
Message-ID: <93365.rc456847436@nixpkgs.nixlore.dev>
In-Reply-To: <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
References: <93365@nixpkgs.nixlore.dev> <93365.patch.01f5b9aabaed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93365#discussion_r456847436
X-GitHub-Login: wsdjeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/spacevim/helptags.patch b/pkgs/applications/editors/spacevim/helptags.patch
> @@ -0,0 +1,18 @@
> [...]
> +index 16688680..fcafd6f7 100644
> +--- a/autoload/SpaceVim.vim
> ++++ b/autoload/SpaceVim.vim
> +@@ -1255,13 +1255,6 @@ function! SpaceVim#end() abort
> +     let &helplang = 'jp'
> +   endif
> +   ""
> +-  " generate tags for SpaceVim

Why this patch is needed? the tags should be generate when spacevim is installed.
