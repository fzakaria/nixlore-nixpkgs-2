From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] flake: fix `lib.trivial.version` when used from a flake
Date: Mon, 30 Oct 2023 17:32:27 +0000
Message-ID: <257100.rc1376586910@nixpkgs.nixlore.dev>
In-Reply-To: <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
References: <257100@nixpkgs.nixlore.dev> <257100.patch.ede5720a0dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257100#discussion_r1376586910
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/__flake-version-info.nix b/lib/__flake-version-info.nix
> @@ -0,0 +1,17 @@
> +# lib overlay to be used by the nixpkgs & nixpkgs/lib flakes
> +# to provide meaningful values for `lib.trivial.version` et al..
> +#
> +# Internal and subject to change, don't use this anywhere else!

```suggestion
# Internal and subject to change, don't use this anywhere else!
# Instead, consider using a public interface, such as this flake here in this directory, `lib/`, or
# use the nixpkgs flake, which applies this logic for you in its `lib` output attribute.
```
