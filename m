From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/kubo: unmount on stop
Date: Wed, 22 Feb 2023 00:26:32 +0000
Message-ID: <213816.rc1113703435@nixpkgs.nixlore.dev>
In-Reply-To: <213816.patch.5fb09c9e3a88@nixpkgs.nixlore.dev>
References: <213816@nixpkgs.nixlore.dev> <213816.patch.5fb09c9e3a88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213816#discussion_r1113703435
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kubo.nix b/nixos/tests/kubo.nix
> @@ -50,12 +50,20 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>      machine.succeed("test ! -e /var/lib/ipfs/")
>  
>      # Test FUSE mountpoint
> +    # The FUSE mount functionality is broken as of v0.13.0.

```suggestion
    # The FUSE mount functionality is broken as of v0.13.0 and v0.17.0.
```
