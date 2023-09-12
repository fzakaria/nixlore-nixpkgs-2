From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: minimal documentation of supported platforms
Date: Tue, 12 Sep 2023 22:39:54 +0000
Message-ID: <254741.rc1323679237@nixpkgs.nixlore.dev>
In-Reply-To: <254741.r1623297762@nixpkgs.nixlore.dev>
References: <254741@nixpkgs.nixlore.dev> <254741.r1623297762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254741#discussion_r1323679237
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/manual.md.in b/doc/manual.md.in
> @@ -13,3 +13,7 @@ builders.md
>  development.md
>  contributing.md
>  ```
> +
> +```{=include=} appendix
> +platform-support.appendix.md
> +```

I feel like this really shouldn't need to be in an appendix. This is fairly important information and should probably be somewhere in the beginning of the manual. Could you look around to see if it would fit somewhere else?
