From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nunavut: 0.6.2 -> 1.0.1
Date: Fri, 05 Feb 2021 20:19:58 +0000
Message-ID: <112072.rc571227315@nixpkgs.nixlore.dev>
In-Reply-To: <112072.patch.adbbf9c2fc45@nixpkgs.nixlore.dev>
References: <112072@nixpkgs.nixlore.dev> <112072.patch.adbbf9c2fc45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112072#discussion_r571227315
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nunavut/default.nix b/pkgs/development/python-modules/nunavut/default.nix
> @@ -19,7 +25,9 @@
>      export HOME=$TMPDIR
>    '';
>  
> -  # repo doesn't contain tests, ensure imports aren't broken
> +  # No tests in pypy package and no git tags yet for release versions, see
> +  # https://github.com/UAVCAN/nunavut/issues/182
> +

Add

```suggestion
  doCheck = false;
```
