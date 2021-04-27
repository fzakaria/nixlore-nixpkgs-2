From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ethminer: provide a CUDA-free version
Date: Tue, 27 Apr 2021 13:30:29 +0000
Message-ID: <120588.rc621210311@nixpkgs.nixlore.dev>
In-Reply-To: <120588.patch.3c678b70983f@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev> <120588.patch.3c678b70983f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588#discussion_r621210311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
> @@ -1,5 +1,6 @@
>  {
>    lib,
> +  stdenv,
>    clangStdenv,
>    fetchFromGitHub,

```suggestion
{ lib
, stdenv
, clangStdenv
, fetchFromGitHub
```

Please format the inputs in this style.
