From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] github actions: update and add to codeowners
Date: Fri, 31 Jul 2020 04:53:33 +0000
Message-ID: <94265.rc463404038@nixpkgs.nixlore.dev>
In-Reply-To: <94265.rc463401872@nixpkgs.nixlore.dev>
References: <94265@nixpkgs.nixlore.dev> <94265.rc463401872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94265#discussion_r463404038
X-GitHub-Login: zowoq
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

Maybe I'm misunderstanding this specific condition? I've seen similar checks to prevent actions running when not in the original repo?
