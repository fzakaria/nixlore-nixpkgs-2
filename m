From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Fri, 03 Sep 2021 20:39:02 +0000
Message-ID: <124157.rc702150176@nixpkgs.nixlore.dev>
In-Reply-To: <124157.patch.fc5196c2f089@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev> <124157.patch.fc5196c2f089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#discussion_r702150176
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/test.c b/pkgs/build-support/libredirect/test.c
> @@ -56,6 +61,14 @@ int main(void)
>  
>      test_spawn();
>      test_system();
> +
> +    // Only run subprocess if no arguments are given
> +    // as the subprocces will be calles without argument

subprocces → subprocess, calles → called
