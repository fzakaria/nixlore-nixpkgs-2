From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlie: 1.6.9 -> 1.7.1
Date: Fri, 02 Jun 2023 21:57:19 +0000
Message-ID: <235315.rc1214879688@nixpkgs.nixlore.dev>
In-Reply-To: <235315.rc1213703589@nixpkgs.nixlore.dev>
References: <235315@nixpkgs.nixlore.dev> <235315.rc1213703589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235315#discussion_r1214879688
X-GitHub-Login: blackheaven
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

 it breaks without it
