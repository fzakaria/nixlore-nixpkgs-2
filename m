From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNS3 needs to setcap on ubridge
Date: Mon, 16 Nov 2020 02:53:02 +0000
Message-ID: <102536.c727702351@nixpkgs.nixlore.dev>
In-Reply-To: <102536@nixpkgs.nixlore.dev>
References: <102536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102536#issuecomment-727702351
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.wrappers seems to be able to provide this functionality.

https://github.com/NixOS/nixpkgs/blob/nixos-20.09/nixos/modules/security/wrappers/default.nix

just got work out how to intergrate this with a running system?
