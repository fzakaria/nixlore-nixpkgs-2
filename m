From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Package.panda3d: init at 1.10.10
Date: Mon, 01 Nov 2021 22:37:37 +0000
Message-ID: <143874.rc740574043@nixpkgs.nixlore.dev>
In-Reply-To: <143874.rc739876679@nixpkgs.nixlore.dev>
References: <143874@nixpkgs.nixlore.dev> <143874.rc739876679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143874#discussion_r740574043
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/panda3d/binary-hashes.nix b/pkgs/development/python-modules/panda3d/binary-hashes.nix
> @@ -0,0 +1,19 @@
> +version : builtins.getAttr version {

that makefile looks pretty hairy
```
elif target == 'linux' and (os.path.isfile("/lib/libc-2.17.so") or os.path.isfile("/lib64/libc-2.17.so")) and os.path.isdir("/opt/python"):
```
If i had seen that, and if fetching the wheel like you do currently works, I don't think I personally would put energy into building it from source.

@SuperSandro2000 What do you think
