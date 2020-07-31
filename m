From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github actions: update and add to codeowners
Date: Fri, 31 Jul 2020 04:43:06 +0000
Message-ID: <94265.rc463401872@nixpkgs.nixlore.dev>
In-Reply-To: <94265.patch.3c9bcd43e71f@nixpkgs.nixlore.dev>
References: <94265@nixpkgs.nixlore.dev> <94265.patch.3c9bcd43e71f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94265#discussion_r463401872
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -1,19 +1,20 @@
> [...]
>      runs-on: ubuntu-latest
>      steps:
>      - uses: actions/checkout@v2
> -    - uses: technote-space/get-diff-action@v1.2.8
> -    - name: editorconfig check
> +    - uses: technote-space/get-diff-action@v2.0.2
> +    - name: Checking EditorConfig
> +      if: github.repository_owner == 'NixOS'

does it not make sense to check this in forks too?
