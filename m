From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: Improve overlays section
Date: Sun, 11 Aug 2024 15:41:43 +0000
Message-ID: <255132.rc1713010521@nixpkgs.nixlore.dev>
In-Reply-To: <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
References: <255132@nixpkgs.nixlore.dev> <255132.patch.de2b045fb766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255132#discussion_r1713010521
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/overlays.chapter.md b/doc/using/overlays.chapter.md
> @@ -1,69 +1,166 @@
> [...]
> -This chapter describes how to extend and change Nixpkgs using overlays.  Overlays are used to add layers in the fixed-point used by Nixpkgs to compose the set of all packages.
> +This chapter describes how to extend and change Nixpkgs using overlays.
>  
> -Nixpkgs can be configured with a list of overlays, which are applied in order. This means that the order of the overlays can be significant if multiple layers override the same package.
> +TODO: Maybe add link to `lib.extends`/`lib.fix`
>  
> -## Installing overlays {#sec-overlays-install}
> +## What are overlays {#sec-overlays-definition}

I think the important question is "what can i do with overlays". The technical correct definition is not as important in the first sentence.

```suggestion
## What are overlays {#sec-overlays-definition}

Overlays can be used in general to extend or change existing attribute sets. Common applications are:

- Adding/extending packages to a locally imported version of nixpkgs
- Overriding packages
- Overriding packageSets
- Extending fixedPoint packageSets such as nixpkgs. (We should maybe explain somewhere what those fixed point package sets are.)

```
