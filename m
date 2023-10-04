From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink: fix build
Date: Wed, 04 Oct 2023 07:53:41 +0000
Message-ID: <258922.rc1345354339@nixpkgs.nixlore.dev>
In-Reply-To: <258922.patch.ac1085548eba@nixpkgs.nixlore.dev>
References: <258922@nixpkgs.nixlore.dev> <258922.patch.ac1085548eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258922#discussion_r1345354339
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/blink/default.nix b/pkgs/applications/emulators/blink/default.nix
> @@ -11,6 +11,13 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-W7yL7Ut3MRygJhFGr+GIj/CK57MkuDTcenft8IvH7jU=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # Drop after next release
    (fetchpatch {
```
