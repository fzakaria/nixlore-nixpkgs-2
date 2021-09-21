From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: document branch-off procedure for maintainers
Date: Tue, 21 Sep 2021 20:37:11 +0000
Message-ID: <138831.rc713400264@nixpkgs.nixlore.dev>
In-Reply-To: <138831.patch.c5711820ad10@nixpkgs.nixlore.dev>
References: <138831@nixpkgs.nixlore.dev> <138831.patch.c5711820ad10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138831#discussion_r713400264
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -274,6 +274,42 @@ version in NixOS for every individual package.  To do this you run
> [...]
> +a stable NixOS release. These releases don't benefit from our regular
> +`haskell-updates` workflow since they *forbid breaking changes* which
> +becomes unfeasible to manage at the scale of our package set. Instead
> +we mostly rely on stable users spotting needed changes and proposing
> +them as a PR.
> +
> +General information on the release process can be found in the
> +[NixOS Releaes Wiki](https://nixos.github.io/release-wiki/Release-Process-Walkthrough.html).

```suggestion
[NixOS Release Wiki](https://nixos.github.io/release-wiki/Release-Process-Walkthrough.html).
```
