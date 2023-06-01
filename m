From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlie: 1.6.9 -> 1.7.1
Date: Thu, 01 Jun 2023 21:32:32 +0000
Message-ID: <235315.rc1213703589@nixpkgs.nixlore.dev>
In-Reply-To: <235315.patch.f96dd8dbe51c@nixpkgs.nixlore.dev>
References: <235315@nixpkgs.nixlore.dev> <235315.patch.f96dd8dbe51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235315#discussion_r1213703589
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curlie/bump-golang-x-sys.patch b/pkgs/tools/networking/curlie/bump-golang-x-sys.patch
> @@ -1,13 +1,15 @@
> [...]
> + module github.com/rs/curlie
> +
>   require (
> - 	golang.org/x/crypto v0.0.0-20180524125353-159ae71589f3
> --	golang.org/x/sys v0.0.0-20191026070338-33540a1f6037
> +-	golang.org/x/crypto v0.1.0
> +-	golang.org/x/sys v0.1.0
> ++	golang.org/x/crypto v0.0.0-20180524125353-159ae71589f3

That doesn't make sense under the title `bump-golang-x-sys.patch`. Probably should drop the patch.
