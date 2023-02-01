From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dino fails to build on aarch64-darwin
Date: Wed, 01 Feb 2023 01:06:19 +0000
Message-ID: <213828.c1411294748@nixpkgs.nixlore.dev>
In-Reply-To: <213828@nixpkgs.nixlore.dev>
References: <213828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213828#issuecomment-1411294748
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A dirty hack:
> 
> ```
>   NIX_LDFLAGS = lib.optionalString stdenv.isDarwin "-lgpg-error";
> ```

Can you provide more context for this? (I'm not sure of the intent.)
