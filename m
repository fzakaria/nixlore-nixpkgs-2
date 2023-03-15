From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Wed, 15 Mar 2023 08:13:36 +0000
Message-ID: <218308.rc1136674291@nixpkgs.nixlore.dev>
In-Reply-To: <218308.rc1120661956@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.rc1120661956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1136674291
X-GitHub-Login: Mic92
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

Both single and double quotes should work in yaml:

```console
$ echo "a: 'foo'" | yq  -P
a: foo
```
