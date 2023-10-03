From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.fileset`: Representation for empty file sets without a base path
Date: Tue, 03 Oct 2023 15:55:30 +0000
Message-ID: <257351.rc1344343997@nixpkgs.nixlore.dev>
In-Reply-To: <257351.patch.4f35f003e6e5@nixpkgs.nixlore.dev>
References: <257351@nixpkgs.nixlore.dev> <257351.patch.4f35f003e6e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257351#discussion_r1344343997
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fileset/README.md b/lib/fileset/README.md
> @@ -41,9 +41,16 @@ An attribute set with these values:
>  - `_type` (constant string `"fileset"`):
>    Tag to indicate this value is a file set.
>  
> -- `_internalVersion` (constant `2`, the current version):
> +- `_internalVersion` (constant `3`, the current version):

Should this be in a file like `fileset/internal/README.md`?
