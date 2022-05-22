From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openldap: 2.4.58 -> 2.6.2
Date: Sun, 22 May 2022 15:11:31 +0000
Message-ID: <173439.c1133916579@nixpkgs.nixlore.dev>
In-Reply-To: <173439@nixpkgs.nixlore.dev>
References: <173439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173439#issuecomment-1133916579
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke build of:
- `python3.pkgs.ldap`: https://hydra.nixos.org/build/177678623
  (has multiple reverse dependencies, too)
- `adtool`: https://hydra.nixos.org/build/177761021
