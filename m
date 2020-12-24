From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc: add md-to-db.sh, convert some sections to CommonMark, add 21.11 release notes stub
Date: Thu, 24 Dec 2020 04:20:29 +0000
Message-ID: <107444.rc548375645@nixpkgs.nixlore.dev>
In-Reply-To: <107444.rc548374725@nixpkgs.nixlore.dev>
References: <107444@nixpkgs.nixlore.dev> <107444.rc548374725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107444#discussion_r548375645
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/nixos-manual.yml b/.github/workflows/nixos-manual.yml
> @@ -0,0 +1,19 @@
> [...]
> +      - 'nixos/**/*.xml'
> +      - 'nixos/**/*.md'
> +
> +jobs:
> +  tests:
> +    runs-on: ubuntu-latest
> +    steps:
> +    - uses: actions/checkout@v2.3.4

I don't have a preference. Does v2 install the latest 2 major version?
