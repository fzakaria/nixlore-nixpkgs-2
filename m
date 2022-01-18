From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Experiment: CODENOTIFY
Date: Tue, 18 Jan 2022 01:15:20 +0000
Message-ID: <155440.rc786355309@nixpkgs.nixlore.dev>
In-Reply-To: <155440.patch.4b268b01931e@nixpkgs.nixlore.dev>
References: <155440@nixpkgs.nixlore.dev> <155440.patch.4b268b01931e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155440#discussion_r786355309
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners.yml b/.github/workflows/codeowners.yml
> @@ -0,0 +1,19 @@
> [...]
> +    name: codenotify
> +    steps:
> +      - uses: actions/checkout@v2
> +        with:
> +          ref: ${{ github.event.pull_request.head.sha }}
> +      - uses: sourcegraph/codenotify@v0.4
> +        env:
> +          GITHUB_TOKEN: ${{ secrets.CODENOTIFY_GITHUB_TOKEN }}

Who is setting this token?
