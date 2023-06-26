From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Mon, 26 Jun 2023 16:09:25 +0000
Message-ID: <207308.rc1242434659@nixpkgs.nixlore.dev>
In-Reply-To: <207308.patch.f8be95e87dcf@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev> <207308.patch.f8be95e87dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#discussion_r1242434659
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle b/pkgs/development/tools/build-managers/gradle/tests/toolchain/proj1/build.gradle
> @@ -0,0 +1,14 @@
> +plugins {
> +	id 'java'
> +    id 'application'

the spacing here seems wrong
