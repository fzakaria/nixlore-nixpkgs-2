From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Fri, 23 Dec 2022 07:58:32 +0000
Message-ID: <207308.rc1056119560@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.f8be95e87dcf@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.f8be95e87dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1056119560
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/src/main/java/Hello.java
> @@ -0,0 +1,5 @@
> +class Hello {
> +    public static void main(String[] args) {
> +        System.out.println("Hello, world!");

Would it make sense to print `Runtime.version().feature()` and check that it matches the toolchain version used to build the project?
