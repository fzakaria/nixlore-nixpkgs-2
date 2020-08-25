From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow alloy on Darwin
Date: Tue, 25 Aug 2020 05:47:19 +0000
Message-ID: <96216.rc476192035@nixpkgs.nixlore.dev>
In-Reply-To: <96216.patch.d7c8a477d05c@nixpkgs.nixlore.dev>
References: <96216@nixpkgs.nixlore.dev> <96216.patch.d7c8a477d05c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96216#discussion_r476192035
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/alloy/default.nix b/pkgs/development/tools/alloy/default.nix
> @@ -44,7 +44,7 @@ let generic = { major, version, src }:
>        homepage = "http://alloytools.org/";
>        downloadPage = "http://alloytools.org/download.html";
>        license = licenses.mit;
> -      platforms = platforms.linux;
> +      platforms = platforms.unix;

Could you change the commit message to

```
alloy: enable build on Darwin
```

The format for commit messages is described in [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
