From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig_210: remove
Date: Sat, 11 Jul 2020 12:12:57 +0000
Message-ID: <92919.r446798801@nixpkgs.nixlore.dev>
In-Reply-To: <92919@nixpkgs.nixlore.dev>
References: <92919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92919#pullrequestreview-446798801
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It _is_ still used in `nixos/modules/config/fonts/fontconfig.nix`.  I suspect we don't really need to support systems with fontconfig < 2.11 (CentOS 6 is the only one I can think of), but in that case we should look into cleaning that reference.
