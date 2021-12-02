From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] quickemu: 2.2.7 -> 3.11 (WfW)
Date: Thu, 02 Dec 2021 01:26:10 +0000
Message-ID: <147948.rc760695157@nixpkgs.nixlore.dev>
In-Reply-To: <147948.rc759463986@nixpkgs.nixlore.dev>
References: <147948@nixpkgs.nixlore.dev> <147948.rc759463986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147948#discussion_r760695157
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -2,6 +2,7 @@
>  , fetchFromGitHub
>  , stdenv
>  , makeWrapper
> +, edk2

> My first draft of this PR had the edk2 listed within 'runtimePaths' but ofborg complained about it being an unknown string.

Can you try keeping `edk2` in args (which you have already done currently) then add `edk2` to `runtimePaths`, then build and test the package and see if things works?
