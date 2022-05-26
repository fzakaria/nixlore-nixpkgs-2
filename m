From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.03 -> 20.09 regression: unable to deploy new (20.09) configuration due to initrd secrets of previous (20.03) configuration
Date: Thu, 26 May 2022 05:31:53 +0000
Message-ID: <101462.c1138169981@nixpkgs.nixlore.dev>
In-Reply-To: <101462@nixpkgs.nixlore.dev>
References: <101462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101462#issuecomment-1138169981
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a workaround, I mounted the Nix store read-write and deleted all the `append-initrd-secrets` symlinks present in my 20.03 generations. Afterwards, I was able to `nixops deploy` the new 20.09 configuration and boot from it. Note, however, that I didn't test whether my 20.03 generations remained bootable or not.

Following this, I was able to rebuild again
