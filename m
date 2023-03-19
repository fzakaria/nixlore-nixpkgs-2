From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: use held back patchelf_0_15 to avoid upstream bug
Date: Sun, 19 Mar 2023 02:45:32 +0000
Message-ID: <221900.r1347347257@nixpkgs.nixlore.dev>
In-Reply-To: <221900@nixpkgs.nixlore.dev>
References: <221900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221900#pullrequestreview-1347347257
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested with:

```nix
    emacs = {
      enable = true;
      package = pkgs.emacs28NativeComp;
      extraPackages = epkgs:
        with epkgs; [
          # agda2-mode # Needs to be from same build as agda
          vterm
        ];
    };
```

on staging-next

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
