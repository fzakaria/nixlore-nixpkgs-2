From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Tue, 25 May 2021 07:49:05 +0000
Message-ID: <124273.rc638540269@nixpkgs.nixlore.dev>
In-Reply-To: <124273.rc638330195@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev> <124273.rc638330195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#discussion_r638540269
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
> @@ -0,0 +1,20 @@
> [...]
> +          # required to find all branches
> +          fetch-depth: 0
> +      - name: Create backport PRs
> +        uses: zeebe-io/backport-action@9b8949dcd4295d364b0939f07d0c7593598d26cd
> +        with:
> +          github_token: ${{ secrets.GITHUB_TOKEN }}
> +          github_workspace: ${{ github.workspace }}
> +          version: 9b8949dcd4295d364b0939f07d0c7593598d26cd

Not easily, I've added comments for now.
