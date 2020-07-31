From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github actions: update and add to codeowners
Date: Fri, 31 Jul 2020 05:29:50 +0000
Message-ID: <94265.rc463412441@nixpkgs.nixlore.dev>
In-Reply-To: <94265.patch.07a018ae0235@nixpkgs.nixlore.dev>
References: <94265@nixpkgs.nixlore.dev> <94265.patch.07a018ae0235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94265#discussion_r463412441
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -13,6 +13,9 @@
>  # GitHub actions
>  /.github/workflows @Mic92 @zowoq
>  
> +# EditorConfig
> +/.editorconfig @Mic92 @zowoq

Added this as modifying the file could mess with the linter results
