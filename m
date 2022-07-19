From: "viq" <viq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/admin/salt: Fix with ZeroMQ 23.0.0 and newer
Date: Tue, 19 Jul 2022 20:14:23 +0000
Message-ID: <179930.rc924917667@nixpkgs.nixlore.dev>
In-Reply-To: <179930.rc922819906@nixpkgs.nixlore.dev>
References: <179930@nixpkgs.nixlore.dev> <179930.rc922819906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179930#discussion_r924917667
X-GitHub-Login: viq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
> @@ -29,6 +29,7 @@ python3.pkgs.buildPythonApplication rec {
>  
>    patches = [
>      ./fix-libcrypto-loading.patch
> +    ./fix-newer-zeromq.patch

I *think* I did it, but I have no idea what I'm doing, nor how to test it.
