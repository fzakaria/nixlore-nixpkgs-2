From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Sun, 20 Sep 2020 22:07:52 +0000
Message-ID: <98316.rc491740237@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#discussion_r491740237
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/78.nix b/pkgs/development/interpreters/spidermonkey/78.nix
> @@ -0,0 +1,96 @@
> [...]
> +                        # to buid icu? seems weird
> +                        yasm
> +                        # for llvm-objdump
> +                        llvmPackages.llvm
> +                      ];
> +
> +  patches = [
> +    (fetchpatch {

```suggestion
    # https://mail.gnome.org/archives/distributor-list/2020-August/msg00000.html
    (fetchpatch {
```
