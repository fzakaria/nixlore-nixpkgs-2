From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ugrep: init at 2.4.1
Date: Fri, 24 Jul 2020 23:41:08 +0000
Message-ID: <93296.rc460331350@nixpkgs.nixlore.dev>
In-Reply-To: <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
References: <93296@nixpkgs.nixlore.dev> <93296.patch.1e5f6f2970b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93296#discussion_r460331350
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/ugrep/default.nix b/pkgs/tools/text/ugrep/default.nix
> @@ -0,0 +1,26 @@
> +{ fetchFromGitHub, stdenv, pcre2, boost, zlib, lzham }:

```suggestion
{ stdenv, fetchFromGitHub, boost, bzip2, lz4, pcre2, xz, zlib}:
```
We can add the other optional deps and I think `lzham` may be the wrong package?
