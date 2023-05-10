From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: add small blurb for first time contributors
Date: Wed, 10 May 2023 05:07:38 +0000
Message-ID: <230994.rc1189364125@nixpkgs.nixlore.dev>
In-Reply-To: <230994.patch.cf7fda4c5967@nixpkgs.nixlore.dev>
References: <230994@nixpkgs.nixlore.dev> <230994.patch.cf7fda4c5967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230994#discussion_r1189364125
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -51,6 +51,14 @@ Below is a short excerpt of some points in there:
>  
>  See the nixpkgs manual for more details on [standard meta-attributes](https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes).
>  
> +## First Time contributors
> +
> +You will need to add yourself to [maintainers](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers)

You do **not** need to for pass by contributions. Adding your self as a maintainer means that you want to take over long term responsibility for a "package" or "module".

Thing is, that you need to add yourself to the maintainers file in a separate commit from the changes that will reference yourself the first time.

This way, the changes to the package or module can be reverted without removing the contributor from the maintainers file, which in worst case might break other packages where they are maintainers in.
