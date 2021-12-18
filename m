From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/*: split docs build
Date: Sat, 18 Dec 2021 16:52:01 +0000
Message-ID: <149532.rc771843793@nixpkgs.nixlore.dev>
In-Reply-To: <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
References: <149532@nixpkgs.nixlore.dev> <149532.patch.50954ad1c584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149532#discussion_r771843793
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -21,6 +21,10 @@
>  , options
>  , transformOptions ? lib.id  # function for additional tranformations of the options
>  , revision ? "" # Specify revision for the options
> +# a set of options the docs we are generated will be merged into, as if by recursiveUpdate.

```suggestion
# a set of options the docs we are generating will be merged into, as if by recursiveUpdate.
```

or

```suggestion
# a set of options the docs we generated will be merged into, as if by recursiveUpdate.
```
