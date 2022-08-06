From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoise-tts: init at 2.3.0
Date: Sat, 06 Aug 2022 00:14:28 +0000
Message-ID: <176924.rc939453944@nixpkgs.nixlore.dev>
In-Reply-To: <176924.patch.311cc0ed3479@nixpkgs.nixlore.dev>
References: <176924@nixpkgs.nixlore.dev> <176924.patch.311cc0ed3479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176924#discussion_r939453944
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rotary-embedding-torch/default.nix b/pkgs/development/python-modules/rotary-embedding-torch/default.nix
> @@ -0,0 +1,21 @@
> +{ python3Packages, lib }:

Please split inputs on multiple lines. (Personal preference, enables better investigations with `git blame`)
