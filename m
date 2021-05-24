From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Mon, 24 May 2021 22:27:34 +0000
Message-ID: <124273.rc638330195@nixpkgs.nixlore.dev>
In-Reply-To: <124273.patch.b26fc090cb4b@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev> <124273.patch.b26fc090cb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#discussion_r638330195
X-GitHub-Login: zowoq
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

Probably worth adding a comment that this needs to be in sync with `uses: zeebe-io/backport-action@***`
