From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 5.7 -> 5.9
Date: Tue, 10 Jan 2023 07:49:32 +0000
Message-ID: <205299.rc1065432217@nixpkgs.nixlore.dev>
In-Reply-To: <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
References: <205299@nixpkgs.nixlore.dev> <205299.patch.20b50b7a8f85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205299#discussion_r1065432217
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/jabref/default.nix b/pkgs/applications/office/jabref/default.nix
> @@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
>      forceShare = [ "dummy" ];
>      outputHashMode = "recursive";
>      outputHash = {
> -      x86_64-linux = "sha256-OicHJVFxHGPE76bEDoLhkEhVcAJmplqjoh2I3nnVaLA=";
> +      x86_64-linux = "sha256-0kB9tass78987hK2lEG9cnEVdLUZqvSVt5WtltHdYyI=";
>        aarch64-linux = "sha256-8QWmweptL/+pSO6DhfBLaLcBrfKd4TDsDoXs4TgXvew=";

```suggestion
      aarch64-linux = "sha256-hdJgY1dphPKppjZUURPneNGxzLe9IJ7RYyqxXqncMPk=";
```
