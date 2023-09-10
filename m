From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.blinkstick: blinkstick: 1.2.0 -> unstable-2023-05-04
Date: Sun, 10 Sep 2023 21:27:52 +0000
Message-ID: <246177.rc1320864008@nixpkgs.nixlore.dev>
In-Reply-To: <246177.patch.e5415d50184f@nixpkgs.nixlore.dev>
References: <246177@nixpkgs.nixlore.dev> <246177.patch.e5415d50184f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246177#discussion_r1320864008
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12992,6 +12992,12 @@
> [...]
>      name = "Periklis Tsirakidis";
>    };
> +  perstark = {
> +    email = "perstark.se@gmail.com";
> +    github = "perstarkse";
> +    githubId = 63069986;
> +    name = "Per Stark";
> +  };

Please move this change to a separate commit titled "maintainers: add perstark", preceeding the changes in blinkstick.
