From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Added out-of-date package reports to github templates
Date: Wed, 21 Oct 2020 11:20:23 +0000
Message-ID: <100482.rc509195866@nixpkgs.nixlore.dev>
In-Reply-To: <100482.patch.7f271858cd32@nixpkgs.nixlore.dev>
References: <100482@nixpkgs.nixlore.dev> <100482.patch.7f271858cd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100482#discussion_r509195866
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/ISSUE_TEMPLATE/out_of_date_package_report.md b/.github/ISSUE_TEMPLATE/out_of_date_package_report.md
> @@ -0,0 +1,48 @@
> [...]
> +
> +
> +
> +<!--
> +You can use the "Go to file" functionality on github to find the package
> +Then you can go to the history for this package
> +Find the latest "package_name: old_version -> new_version" commit
> +The "new_version" is the the current version of the package

While this is mostly correct, people should really look into the `.nix` file and look for `version= `.
But the first check should actually be on https://search.nixos.org/packages?channel=unstable as the versions there should be up-to-date with nixpkgs (at most few days behind, when there is something seriously broken).
