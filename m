From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] create-amis.sh: fixup shellcheck issues, improve error logging, and add configurable service names
Date: Fri, 30 Oct 2020 16:33:51 +0000
Message-ID: <102173.rc515226115@nixpkgs.nixlore.dev>
In-Reply-To: <102173.patch.74a577b29361@nixpkgs.nixlore.dev>
References: <102173@nixpkgs.nixlore.dev> <102173.patch.74a577b29361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102173#discussion_r515226115
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/ec2/create-amis.sh b/nixos/maintainers/scripts/ec2/create-amis.sh
> @@ -1,13 +1,15 @@
> [...]
>  # <nixos/release.nix> amazonImage attribute. Images are uploaded and
>  # registered via a home region, and then copied to other regions.
> 
> -# The home region requires an s3 bucket, and a "vmimport" IAM role
> -# with access to the S3 bucket.  Configuration of the vmimport role is
> -# documented in
> +# The home region requires an s3 bucket, and an IAM role named, by default,
> +# "vmimport" IAM role with access to the S3 bucket. The name can be

```suggestion
# The home region requires an s3 bucket, and an IAM role named "vmimport"
# (by default) with access to the S3 bucket. The name can be
```
