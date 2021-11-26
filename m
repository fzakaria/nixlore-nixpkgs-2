From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `yescrypt` user passwords do not function
Date: Fri, 26 Nov 2021 12:30:41 +0000
Message-ID: <147312.c979944785@nixpkgs.nixlore.dev>
In-Reply-To: <147312@nixpkgs.nixlore.dev>
References: <147312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147312#issuecomment-979944785
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can at least confirm that enabling `withLibxcrypt` in linux-pam allows login with yescrypt-hashed passwords. I’m not certain the broader implications of that change, but it’s probably a long-term goal. FWIW the [users-groups module presently warns if a yescrypt hash is configured](https://github.com/NixOS/nixpkgs/blob/27abb57b7fff5c4164de6ec3dd6840177e83a11e/nixos/modules/config/users-groups.nix#L658-L683).
> 
> Where in the manual does it recommend bare `mkpasswd`? In [NixOS installation](https://nixos.org/manual/nixos/stable/#sec-installation) it has `mkpasswd -m sha-512`.

Ah nevermind then it's not as urgent now
