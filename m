From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] coqPackages.mkCoqDerivation: add a lib.overrideCoqDerivation function
Date: Sat, 03 Sep 2022 05:23:10 +0000
Message-ID: <188766.rc962106346@nixpkgs.nixlore.dev>
In-Reply-To: <188766.patch.49e6d1b81329@nixpkgs.nixlore.dev>
References: <188766@nixpkgs.nixlore.dev> <188766.patch.49e6d1b81329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188766#discussion_r962106346
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/coq/overrideCoqDerivation/default.nix b/pkgs/test/coq/overrideCoqDerivation/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      {
> +        defaultVersion = "9999";
> +        release."9999".sha256 = lib.fakeSha256;
> +      }
> +      coqPackages.QuickChick;
> +in
> +
> +runCommandNoCC

```suggestion
runCommand
```
