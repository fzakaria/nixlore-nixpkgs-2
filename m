From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnupg23: add variant for beta 2.3.3
Date: Fri, 21 May 2021 12:31:48 +0000
Message-ID: <121083.r665407503@nixpkgs.nixlore.dev>
In-Reply-To: <121083@nixpkgs.nixlore.dev>
References: <121083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121083#pullrequestreview-665407503
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, been testing this and seems to work OK:
- Yubikey enc/sign/auth
- TPM2+nistp256 enc/sign/auth

Added some code to make tpm2 work with tpm2-tss 

Had to add `disable-ccid` to `~/.gnupg/scdaemon.conf` for Yubikeys to work.

Thx for doing this PR :)
