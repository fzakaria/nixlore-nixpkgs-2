From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 1.0.0-alpha.24 -> 1.0.0-alpha.31
Date: Wed, 06 Jan 2021 13:18:30 +0000
Message-ID: <108506.rc552600439@nixpkgs.nixlore.dev>
In-Reply-To: <108506.patch.e5b7330471da@nixpkgs.nixlore.dev>
References: <108506@nixpkgs.nixlore.dev> <108506.patch.e5b7330471da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108506#discussion_r552600439
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -1,26 +1,28 @@
> [...]
> +, rustPlatform
>  , xxHash
>  , zstd
> -, darwin
> -, gitImportSupport ? true
> -, libgit2 ? null
> +# Optionals
> +, gitImportSupport ? true, libgit2 ? null

```suggestion
, gitImportSupport ? true, libgit2
```
