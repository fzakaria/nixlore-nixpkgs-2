From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.optionType` and use it for `freeformType`
Date: Sun, 12 Dec 2021 19:33:50 +0000
Message-ID: <149689.rc767317605@nixpkgs.nixlore.dev>
In-Reply-To: <149689.patch.5cbeddfde486@nixpkgs.nixlore.dev>
References: <149689@nixpkgs.nixlore.dev> <149689.patch.5cbeddfde486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149689#discussion_r767317605
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -63,6 +63,10 @@ merging is handled.
>      ```
>      :::
>  
> +`types.type`
> +
> +:   The type of a type itself.

To understand what this is about, I had to read the source & test itself. While this is a rather niche thing, it'd still make sense to explain this a little bit more detailed here, right?
