From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: build NixOS/Nixpkgs manuals
Date: Sun, 06 Dec 2020 07:06:09 +0000
Message-ID: <106036.rc536974273@nixpkgs.nixlore.dev>
In-Reply-To: <106036.rc536973928@nixpkgs.nixlore.dev>
References: <106036@nixpkgs.nixlore.dev> <106036.rc536973928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106036#discussion_r536974273
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual.yml b/.github/workflows/manual.yml
> @@ -0,0 +1,30 @@
> +name: "Build NixOS manual"
> +
> +on:
> +  pull_request_target:
> +    paths:
> +      - 'nixos/**'

I reverted and only added the restrict-eval part.
