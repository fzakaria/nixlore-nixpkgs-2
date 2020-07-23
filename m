From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make -nostdinc work as intended
Date: Thu, 23 Jul 2020 00:23:28 +0000
Message-ID: <91974.rc459155186@nixpkgs.nixlore.dev>
In-Reply-To: <91974.patch.96092dc93640@nixpkgs.nixlore.dev>
References: <91974@nixpkgs.nixlore.dev> <91974.patch.96092dc93640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91974#discussion_r459155186
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/stdio.h b/pkgs/test/cc-wrapper/stdio.h
> @@ -0,0 +1 @@
> +static void foo() {}

should this be:
```suggestion
static void foo(void) {}
```
since you don't pass it an argument?
