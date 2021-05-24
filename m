From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Mon, 24 May 2021 22:27:30 +0000
Message-ID: <124273.rc638330171@nixpkgs.nixlore.dev>
In-Reply-To: <124273.patch.b26fc090cb4b@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev> <124273.patch.b26fc090cb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#discussion_r638330171
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -0,0 +1,20 @@
> [...]
> +    types: [closed]
> +jobs:
> +  backport:
> +    name: Create backport PRs
> +    if: github.event.pull_request.merged == true
> +    runs-on: ubuntu-latest
> +    steps:
> +      - uses: actions/checkout@v2.3.4

We're using `@v2` in the other actions.

```suggestion
      - uses: actions/checkout@v2
```
