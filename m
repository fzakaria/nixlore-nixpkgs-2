From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s3ql: 3.3.2 -> 3.6.0
Date: Mon, 07 Dec 2020 22:13:30 +0000
Message-ID: <106283.rc537872835@nixpkgs.nixlore.dev>
In-Reply-To: <106283.patch.e405f809ee6b@nixpkgs.nixlore.dev>
References: <106283@nixpkgs.nixlore.dev> <106283.patch.e405f809ee6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106283#discussion_r537872835
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/s3ql/default.nix b/pkgs/tools/backup/s3ql/default.nix
> @@ -1,31 +1,48 @@
> -{ stdenv, fetchFromGitHub, python3Packages, sqlite, which }:
> +{ stdenv, fetchFromGitHub, fetchpatch, python3Packages, sqlite, which, psmisc }:

```suggestion
{ stdenv, fetchFromGitHub, fetchpatch, python3Packages, sqlite, which, psmisc, makeWrapper }:
```
