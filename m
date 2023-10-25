From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.difference`: init
Date: Wed, 25 Oct 2023 20:27:48 +0000
Message-ID: <259065.rc1372290959@nixpkgs.nixlore.dev>
In-Reply-To: <259065.rc1369907069@nixpkgs.nixlore.dev>
References: <259065@nixpkgs.nixlore.dev> <259065.rc1369907069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259065#discussion_r1372290959
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -678,6 +678,54 @@ tree=(
> [...]
> +    [a/x]=0
> +    [a/y]=1
> +    [a/z]=1
> +    [b]=1
> +    [c]=1
> +)
> +checkFileset 'difference ./. ./a/x'
> +

Did that!
