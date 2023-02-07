From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vte: use vte without any GUI dependencies; nixos/no-x-libs: add vte
Date: Tue, 07 Feb 2023 16:30:00 +0000
Message-ID: <213783.c1421062499@nixpkgs.nixlore.dev>
In-Reply-To: <213783@nixpkgs.nixlore.dev>
References: <213783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213783#issuecomment-1421062499
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a few ancillary files that are pointless without VTE are installed.

If they are alone but not when you need them on a remote machine to which you connect over ssh.

Right now I only need vte for https://github.com/NixOS/nixpkgs/blob/177b80f61d05794615e9b2244b183a5c95239699/nixos/modules/config/vte.nix#L9-L13
