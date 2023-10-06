From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] candy-icons: init at unstable-2023-12-31
Date: Fri, 06 Oct 2023 17:16:36 +0000
Message-ID: <259294.rc1349042416@nixpkgs.nixlore.dev>
In-Reply-To: <259294.r1662400266@nixpkgs.nixlore.dev>
References: <259294@nixpkgs.nixlore.dev> <259294.r1662400266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259294#discussion_r1349042416
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/candy-icons/default.nix b/pkgs/data/icons/candy-icons/default.nix
> @@ -0,0 +1,31 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
}:
```
Small nit since this formatting is more popular in nixpkgs
