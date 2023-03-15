From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: keep sorted
Date: Wed, 15 Mar 2023 08:17:25 +0000
Message-ID: <218308.rc1136678176@nixpkgs.nixlore.dev>
In-Reply-To: <218308.patch.4a694fc50007@nixpkgs.nixlore.dev>
References: <218308@nixpkgs.nixlore.dev> <218308.patch.4a694fc50007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218308#discussion_r1136678176
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-maintainers-sorted.yaml b/.github/workflows/check-maintainers-sorted.yaml
> @@ -0,0 +1,31 @@
> [...]
> +  nixos:
> +    runs-on: ubuntu-latest
> +    if: github.repository_owner == 'NixOS'
> +    steps:
> +      - uses: actions/checkout@v3
> +        with:
> +          # pull_request_target checks out the base branch by default
> +          ref: refs/pull/${{ github.event.pull_request.number }}/merge

```suggestion
```
