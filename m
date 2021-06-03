From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Thu, 03 Jun 2021 17:48:33 +0000
Message-ID: <123046.rc645009350@nixpkgs.nixlore.dev>
In-Reply-To: <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r645009350
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -11,5 +11,52 @@ In addition to numerous new and upgraded packages, this release has the followin
>  ## Backward Incompatibilities
>  
>  * The `staticjinja` package has been upgraded from 1.0.4 to 2.0.0
> +* The `paperless` module and package have been removed. All users should migrate the to
> +  successor `paperless-ng` instead. The Paperless project [has been
> +  archived](https://github.com/the-paperless-project/paperless/commit/9b0063c9731f7c5f65b1852cb8caff97f5e40ba4)
> +  and advices all users to use `Paperless-ng` instead.

Thanks @andir!

(Looks good, just one nitpick: I think this should be ‘advi**s**es’)
