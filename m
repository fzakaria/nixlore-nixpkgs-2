From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Tue, 25 May 2021 05:14:51 +0000
Message-ID: <124273.rc638459636@nixpkgs.nixlore.dev>
In-Reply-To: <124273.rc638330171@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev> <124273.rc638330171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#discussion_r638459636
X-GitHub-Login: domenkozar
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

Shouldn't we update the other actions then?
