From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] .github/workflows/update-terraform-providers.yml: init
Date: Tue, 04 Jan 2022 07:51:26 +0000
Message-ID: <153416.rc777881330@nixpkgs.nixlore.dev>
In-Reply-To: <153416.patch.bcd238a0270f@nixpkgs.nixlore.dev>
References: <153416@nixpkgs.nixlore.dev> <153416.patch.bcd238a0270f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153416#discussion_r777881330
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/update-terraform-providers.yml b/.github/workflows/update-terraform-providers.yml
> @@ -0,0 +1,47 @@
> [...]
> +        uses: peter-evans/create-pull-request@v3
> +        with:
> +          body: |
> +            Automatic update of terraform providers.
> +
> +            Created by [update-terraform-providers](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/update-terraform-providers.yml) action.
> +
> +            @ofborg build terraform-full

Seems this doesn't trigger `ofborg` for some reason.
