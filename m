From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mplhep: init at 0.3.28
Date: Wed, 28 Jun 2023 05:16:27 +0000
Message-ID: <240218.rc1244692807@nixpkgs.nixlore.dev>
In-Reply-To: <240218.patch.560a07f5070b@nixpkgs.nixlore.dev>
References: <240218@nixpkgs.nixlore.dev> <240218.patch.560a07f5070b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240218#discussion_r1244692807
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mplhep/default.nix b/pkgs/development/python-modules/mplhep/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    matplotlib
> +    uhi
> +    mplhep-data
> +  ];
> +
> +  checkInputs = [

```suggestion
  nativeCheckInputs = [
```
We should use `nativeCheckInputs` here.
see, https://github.com/NixOS/nixpkgs/pull/206742
