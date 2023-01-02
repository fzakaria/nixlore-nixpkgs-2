From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 02 Jan 2023 13:58:09 +0000
Message-ID: <207308.rc1060049056@nixpkgs.nixlore.dev>
In-Reply-To: <207308.rc1056119560@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.rc1056119560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1060049056
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
> @@ -0,0 +1,5 @@
> +class Hello {
> +    public static void main(String[] args) {
> +        System.out.println("Hello, world!");

Done (both checking in the Java code *and* checking that the version is present in the output in tests.nix). Please resolve this thread if it looks good to you :)
