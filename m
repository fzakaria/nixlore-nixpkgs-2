From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: Extend the default configuration for NixOS
Date: Thu, 27 May 2021 18:36:17 +0000
Message-ID: <122605.c849852819@nixpkgs.nixlore.dev>
In-Reply-To: <122605@nixpkgs.nixlore.dev>
References: <122605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122605#issuecomment-849852819
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@evils that part's a bit complicated due to NixOS vs. Nix outside of NixOS, Nix store paths (that get garbage collected), and copying Sway's default configuration file (which should not contain any Nix store paths that will get GCed). Together with the Git history that hopefully explains the reasoning at the time.

https://github.com/NixOS/nixpkgs/pull/122995/files#diff-635aedb425667b0a9cd9ecab374760ed0c32a1853a15e95d5fb86cdfc047da1f might also help explaining it.
