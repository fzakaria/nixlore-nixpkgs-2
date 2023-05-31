From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: 2.7.0 -> 2.8.0
Date: Wed, 31 May 2023 21:07:40 +0000
Message-ID: <233994.c1570958396@nixpkgs.nixlore.dev>
In-Reply-To: <233994@nixpkgs.nixlore.dev>
References: <233994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233994#issuecomment-1570958396
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described in the links above, the `rec` construct is also an
anti-pattern, which I intentionally avoided while writing the
definition.

Sandro ***@***.***> writes:

> @SuperSandro2000 commented on this pull request.
>
>
>
>>  let
> -  pname = "pyrosimple";
> -  version = "2.7.0";
> + pname = "pyrosimple";
> + version = "2.8.0";
> +in buildPythonPackage {
> +  inherit pname version;
>
> ```suggestion
> buildPythonPackage rec {
>   pname = "pyrosimple";
>   version = "2.8.0";
> ```
>
> -- 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/233994#pullrequestreview-1454054087
> You are receiving this because your review was requested.
>
> Message ID: ***@***.***>
