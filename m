From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build(deps): bump technote-space/get-diff-action from v2.0.2 to v2.0.3
Date: Mon, 03 Aug 2020 09:43:17 +0000
Message-ID: <94593.rc464307223@nixpkgs.nixlore.dev>
In-Reply-To: <94593.rc464260727@nixpkgs.nixlore.dev>
References: <94593@nixpkgs.nixlore.dev> <94593.rc464260727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94593#discussion_r464307223
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
> @@ -10,6 +10,8 @@ jobs:
>      runs-on: ubuntu-latest
>      steps:
>      - uses: actions/checkout@v2
> +      with:
> +        fetch-depth: 0

I looked a while back out of curiosity, IIRC there was at least one large tarball and a few other things that probably shouldn't have been checked in.

I think I saved the results somewhere, I'll see if i can find them or I'll recheck the repo.
