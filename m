From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bluewalker: init at 0.3.0
Date: Sat, 04 Jun 2022 14:21:12 +0000
Message-ID: <176242.rc889548659@nixpkgs.nixlore.dev>
In-Reply-To: <176242.patch.60e0a52f11fa@nixpkgs.nixlore.dev>
References: <176242@nixpkgs.nixlore.dev> <176242.patch.60e0a52f11fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176242#discussion_r889548659
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/bluewalker/default.nix b/pkgs/tools/bluetooth/bluewalker/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ldflags = [ # omit some things for a smaller binary
> +    "-w" # omit the DWARF symbol table
> +    "-s" # omit symbol table and debug info
> +  ];
> +
> +  meta = with lib; {
> +    description = "Simple command line Bluetooth LE scanner";
> +    homepage = src.meta.homepage;

Much easier for the reviews who are processing update and alike if it's possible to go to upstream's website which additional effort.

```suggestion
    homepage = "https://gitlab.com/jtaimisto/bluewalker";
```
