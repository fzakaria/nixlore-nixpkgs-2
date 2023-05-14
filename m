From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Move artifact installation logic to the wrapper
Date: Sun, 14 May 2023 22:17:43 +0000
Message-ID: <231675.rc1193217673@nixpkgs.nixlore.dev>
In-Reply-To: <231675.rc1193082779@nixpkgs.nixlore.dev>
References: <231675@nixpkgs.nixlore.dev> <231675.rc1193082779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231675#discussion_r1193217673
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/wrapper.nix b/pkgs/development/compilers/flutter/wrapper.nix
> @@ -35,9 +37,25 @@
>  let
>    # By default, Flutter stores downloaded files (such as the Pub cache) in the SDK directory.

right, done
