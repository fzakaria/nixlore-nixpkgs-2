From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sun, 31 Dec 2023 19:41:38 +0000
Message-ID: <260006.c1873024194@nixpkgs.nixlore.dev>
In-Reply-To: <260006@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#issuecomment-1873024194
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `environmentFile` can be changed to `environmentFiles` and `type` can be changed from `nullOf path` to `listOf path` to solve the conflict with `jitsi-meet.nix`

https://github.com/amalgame21/jitsimeet-nixos-module/blob/main/prosody-environmentFiles.nix

Sorry I don't know how to use github :-(
