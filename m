From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Mon, 13 Mar 2023 07:21:09 +0000
Message-ID: <218308.rc1133524802@nixpkgs.nixlore.dev>
In-Reply-To: <218308.rc1120661956@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.rc1120661956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1133524802
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-maintainers-sorted.yaml b/.github/workflows/check-maintainers-sorted.yaml
> @@ -0,0 +1,31 @@
> [...]
> +      - 'maintainers/maintainer-list.nix'
> +permissions:
> +  contents: read
> +
> +jobs:
> +  nixos:
> +    runs-on: ubuntu-latest
> +    if: github.repository_owner == 'NixOS'

What should we use then ? Double quotes ?
