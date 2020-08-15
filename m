From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: make mount have the +s bit.
Date: Sat, 15 Aug 2020 18:47:45 +0000
Message-ID: <95444.rc471023143@nixpkgs.nixlore.dev>
In-Reply-To: <95444.patch.2519e54befed@nixpkgs.nixlore.dev>
References: <95444@nixpkgs.nixlore.dev> <95444.patch.2519e54befed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95444#discussion_r471023143
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/misc.nix b/nixos/tests/misc.nix
> @@ -112,6 +124,22 @@ import ./make-test-python.nix ({ pkgs, ...} : rec {
>            machine.succeed("touch /tmp2/x")
>            machine.succeed("grep '/tmp2 tmpfs' /proc/mounts")
>  
> +      with subtest("Whether mounting by a user is possible (PR 95444)"):

```suggestion
      with subtest("Whether mounting by a user is possible with the `user` option in fstab (#95444)"):
```
