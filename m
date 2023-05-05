From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: move into the directory named alike
Date: Fri, 05 May 2023 19:21:41 +0000
Message-ID: <223429.rc1186431504@nixpkgs.nixlore.dev>
In-Reply-To: <223429.patch.46534c43b576@nixpkgs.nixlore.dev>
References: <223429@nixpkgs.nixlore.dev> <223429.patch.46534c43b576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223429#discussion_r1186431504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/wrap-octave.nix b/pkgs/development/interpreters/octave/wrap-octave.nix
> @@ -1,10 +1,9 @@
> -{ lib
> -, octave
> +{ octave

```suggestion
{ lib
, octave
```
