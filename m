From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Compressed firmware
Date: Fri, 13 May 2022 09:13:37 +0000
Message-ID: <172820.c1125830478@nixpkgs.nixlore.dev>
In-Reply-To: <172820@nixpkgs.nixlore.dev>
References: <172820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172820#issuecomment-1125830478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps add an explicit attribute to `all-packages.nix` for compressed variant of the huge FW package?  Otherwise I suspect that it won't get into cache.nixos.org and people won't get on-disk savings unless they GC the uncompressed package after every change to the compressed one.
