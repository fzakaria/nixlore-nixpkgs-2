From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyclip: init at 0.5.4
Date: Mon, 01 Nov 2021 08:44:13 +0000
Message-ID: <144031.rc740041947@nixpkgs.nixlore.dev>
In-Reply-To: <144031.patch.5d70e696220d@nixpkgs.nixlore.dev>
References: <144031@nixpkgs.nixlore.dev> <144031.patch.5d70e696220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144031#discussion_r740041947
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyclip/default.nix b/pkgs/development/python-modules/pyclip/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  checkInputs = [ pytest xclip xvfb-run ];
> +
> +  checkPhase = ''
> +    xvfb-run -s '-screen 0 800x600x24' pytest tests
> +  '';
> +
> +  meta = with lib; {
> +    description = "Cross-platform clipboard utilities supporting both binary and text data.";

```suggestion
    description = "Cross-platform clipboard utilities supporting both binary and text data";
```

see `meta.description` part of https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
