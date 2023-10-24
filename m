From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset.fileFilter`: init
Date: Tue, 24 Oct 2023 09:29:12 +0000
Message-ID: <260265.rc1369874384@nixpkgs.nixlore.dev>
In-Reply-To: <260265.patch.f4e004304952@nixpkgs.nixlore.dev>
References: <260265@nixpkgs.nixlore.dev> <260265.patch.f4e004304952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260265#discussion_r1369874384
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/tests.sh b/lib/fileset/tests.sh
> @@ -678,6 +678,73 @@ tree=(
> [...]
> +rm -rf -- *
> +
> +# It's lazy
> +tree=(
> +    [b]=1
> +    [c/a]=1
> +)
> +# Note that union evaluates the first argument first if necessary, that's why we can use ./c/a here

```suggestion
# Note that union evaluates the first argument first if necessary. That's why we can use ./c/a here
```

```suggestion
# Note that union evaluates the first argument first if necessary, so that's why we can use ./c/a here
```
