From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Fri, 02 Oct 2020 13:41:00 +0000
Message-ID: <99319.rc498828439@nixpkgs.nixlore.dev>
In-Reply-To: <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498828439
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  sourceRoot = ".";
> +
> +  src = fetchurl {
> +    url = "https://tools.ietf.org/tools/msglint/msglint-${version}.tar.gz";
> +    sha256 = "1yasj6nijip3z86m526bsssd5vgqrx233azvpz1c0z564wngvzbm";
> +  };
> +
> +  patches = [ ./fixfree.patch ];

```suggestion
  patches = [
    # What does this patch fix?
    ./fixfree.patch
  ];
```
