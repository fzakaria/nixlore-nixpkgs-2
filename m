From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:43:51 +0000
Message-ID: <136489.rc706596825@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.45398d7b54d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706596825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/nim-packages/fetch-nimble/builder.sh b/pkgs/development/nim-packages/fetch-nimble/builder.sh
> @@ -0,0 +1,12 @@
> +source $stdenv/setup
> +export HOME=$NIX_BUILD_TOP

```suggestion
export HOME=$(mktemp -d)
```
