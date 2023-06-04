From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epilys-bb: init at unstable-2020-12-04
Date: Sun, 04 Jun 2023 00:54:59 +0000
Message-ID: <235799.rc1216003770@nixpkgs.nixlore.dev>
In-Reply-To: <235799.patch.626bf2b598ff@nixpkgs.nixlore.dev>
References: <235799@nixpkgs.nixlore.dev> <235799.patch.626bf2b598ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235799#discussion_r1216003770
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/epilys-bb/default.nix b/pkgs/tools/system/epilys-bb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    rev = "${version}";
> +    hash = "sha256-ZIm7JMSZ6HY3Po71rfnRkBzSb9k2d89ldfojffh39+4=";
> +  };
> +
> +  cargoHash = "sha256-lVxdTv5H0AGpLZFi1z5XNIjKbMYhp5k3ipw54YCw62s=";
> +
> +  meta = with lib; {
> +    description = "clean simple fast process viewer";

Should be capitalized[^1][^2]

[^1]: https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
[^2]: https://github.com/NixOS/nixpkgs/blob/00fa9b899a765db64dd0ae4f0d5649e4aa9cee37/CONTRIBUTING.md#submitting-changes ("`meta.description` should:" section)

```suggestion
    description = "A clean, simple and fast process viewer";
```
