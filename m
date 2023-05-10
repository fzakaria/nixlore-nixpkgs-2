From: "lizelive" <lizelive@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING.md: add small blurb for first time contributors
Date: Wed, 10 May 2023 14:28:55 +0000
Message-ID: <230994.rc1189998765@nixpkgs.nixlore.dev>
In-Reply-To: <230994.rc1189364125@nixpkgs.nixlore.dev>
References: <230994@nixpkgs.nixlore.dev> <230994.rc1189364125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230994#discussion_r1189998765
X-GitHub-Login: lizelive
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

## Adding self as Maintainer

You only need to add yourself as a [maintainer](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers) if you want to take long term responsibility for a package or module. Otherwise, you can make pass by contributions without being a maintainer.

To add yourself as a maintainer, you need to make a separate commit in the maintainers file before you reference yourself in the changes to the package or module. See [here](https://nixos.org/manual/nixpkgs/unstable/#var-meta-maintainers) for details.

This way, if the changes to the package or module are reverted, you will still remain in the maintainers file and avoid breaking other packages or modules where you are a maintainer.
