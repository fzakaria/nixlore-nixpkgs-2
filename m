From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Tue, 28 Feb 2023 19:20:49 +0000
Message-ID: <218308.rc1120659399@nixpkgs.nixlore.dev>
In-Reply-To: <218308.patch.4a694fc50007@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.patch.4a694fc50007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1120659399
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-maintainers-sorted.yaml b/.github/workflows/check-maintainers-sorted.yaml
> @@ -0,0 +1,31 @@
> +name: "Check that maintainer list is sorted"
> +
> +on:
> +  pull_request_target:
> +    branches:
> +      - master
> +    paths:
> +      - 'maintainers/maintainer-list.nix'

Nits: For consistency with the YAML format I think we should use double quotes.

```suggestion
      - "maintainers/maintainer-list.nix"
```
