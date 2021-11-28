From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: fix cross compilation
Date: Sun, 28 Nov 2021 16:57:06 +0000
Message-ID: <147692.rc757923759@nixpkgs.nixlore.dev>
In-Reply-To: <147692.rc757923186@nixpkgs.nixlore.dev>
References: <147692@nixpkgs.nixlore.dev> <147692.rc757923186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147692#discussion_r757923759
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27784,7 +27784,6 @@ with pkgs;
>      inherit (darwin.apple_sdk.frameworks) CoreServices Cocoa Hypervisor;
>      inherit (darwin.stubs) rez setfile;
>      inherit (darwin) sigtool;
> -    python = python3;

If true, this seems to be a huge problem for cross-compilation in nixpkgs...
