From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Sun, 28 Aug 2022 16:04:10 +0000
Message-ID: <186112.c1229495274@nixpkgs.nixlore.dev>
In-Reply-To: <186112@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#issuecomment-1229495274
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! I’ll take another look at this next week 

> On 28 Aug 2022, at 16:53, kvtb ***@***.***> wrote:
> 
> ﻿
> @kvtb commented on this pull request.
> 
> In pkgs/servers/search/manticoresearch/default.nix:
> 
> > +
> +let columnar = fetchFromGitHub {
> +    owner = "manticoresoftware";
> +    repo = "columnar";
> +    rev = "b211815f";
> +    sha256 = "sha256-7oWqa1P1sGUkaTuMLWz36KhR42SjEWQo/4g+JKAsJOU=";
> +  }; in
> +
> +stdenv.mkDerivation rec {
> +  version = "5.0.2";
> +  pname = "manticoresearch";
> +
> +  src = fetchFromGitHub {
> +    owner = "manticoresoftware";
> +    repo = "manticoresearch";
> +    rev = "5.0.2";
> ⬇️ Suggested change
> -    rev = "5.0.2";
> +    rev = version;
> —
> Reply to this email directly, view it on GitHub, or unsubscribe.
> You are receiving this because you authored the thread.
