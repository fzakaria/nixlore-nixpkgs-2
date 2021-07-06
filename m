From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GHA: add basic eval checks
Date: Tue, 06 Jul 2021 11:46:36 +0000
Message-ID: <129427.rc664481618@nixpkgs.nixlore.dev>
In-Reply-To: <129427.rc664468334@nixpkgs.nixlore.dev>
References: <129427@nixpkgs.nixlore.dev> <129427.rc664468334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129427#discussion_r664481618
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/tarball.yml b/.github/workflows/tarball.yml
> @@ -0,0 +1,15 @@
> [...]
> +
> +on:
> +  pull_request:
> +  push:
> +
> +jobs:
> +  tests:
> +    runs-on: ubuntu-latest

Add a comment then as this will be the only one without the restriction.
