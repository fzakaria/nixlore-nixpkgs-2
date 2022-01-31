From: "xave" <xave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract4: apply patches to fix build on aarch64-darwin
Date: Mon, 31 Jan 2022 17:26:56 +0000
Message-ID: <145654.c1026025964@nixpkgs.nixlore.dev>
In-Reply-To: <145654@nixpkgs.nixlore.dev>
References: <145654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145654#issuecomment-1026025964
X-GitHub-Login: xave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not. 

```
nix upgrade-nix
nix-env -i ocrmypdf
```

This then gives the standard:

```
       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
```
