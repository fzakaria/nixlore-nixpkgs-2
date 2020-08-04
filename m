From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Tue, 04 Aug 2020 19:21:39 +0000
Message-ID: <94658.rc465274974@nixpkgs.nixlore.dev>
In-Reply-To: <94658.rc465184311@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev> <94658.rc465184311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#discussion_r465274974
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -0,0 +1,28 @@
> [...]
> +    steps:
> +    - uses: actions/checkout@v2
> +      with:
> +        fetch-depth: 0
> +    - uses: cachix/install-nix-action@v10
> +      with:
> +        nix_path: nixpkgs=.
> +    - uses: kloenk/ofbuild@0.0.2

Makes sense the code itself just parses git commit messages so complexity will be kept low.
