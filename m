From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Sat, 13 Nov 2021 20:15:25 +0000
Message-ID: <133984.rc748761484@nixpkgs.nixlore.dev>
In-Reply-To: <133984.patch.2d0c6db4abae@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev> <133984.patch.2d0c6db4abae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#discussion_r748761484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/git.nix b/pkgs/applications/version-management/sourcehut/git.nix
> @@ -6,42 +6,109 @@
> [...]
>      inherit src version;
> -    pname = "gitsrht-dispatcher";
> +    sourceRoot = "source/gitsrht-dispatch";
> +    pname = "gitsrht-dispatch";
>      vendorSha256 = "sha256-qWXPHo86s6iuRBhRMtmD5jxnAWKdrWHtA/iSUkdw89M=";
> +    patches = [
> +      # Add support for supplementary groups
> +      patches/redis-socket/git/v3-0003-gitsrht-dispatch-add-support-for-supplementary-gr.patch

```suggestion
      patches/0003-gitsrht-dispatch-add-support-for-supplementary-gr.patch
```
