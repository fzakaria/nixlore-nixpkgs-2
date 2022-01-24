From: "gruve-p" <gruve-p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin_hash: init at 1.0.1
Date: Mon, 24 Jan 2022 16:14:11 +0000
Message-ID: <156497.c1020270262@nixpkgs.nixlore.dev>
In-Reply-To: <156497@nixpkgs.nixlore.dev>
References: <156497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156497#issuecomment-1020270262
X-GitHub-Login: gruve-p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit




> When running `nixpkgs-review pr 156497`:
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/xspchm5hfm592nvrlv7hlyjz61xi525a-groestlcoin_hash-1.0.1.tar.gz.drv':
>          specified: sha256-qVkjviwsKaDMBrf9VwwCzzz1/xPcUdpYd0eAeckiAqY=
>             got:    sha256-Nkco8ZA0rJaT9Mx4NIcptMvzd4h0BsRn2+gomdesirg=
> ```

Its asking for the SRI hash it seems. After reading on https://nixos.wiki/wiki/Nix_Hash im unsure what is the correct syntax:

`sha256 = "sha256-Nkco8ZA0rJaT9Mx4NIcptMvzd4h0BsRn2+gomdesirg=";`

or

`hash = "sha256-Nkco8ZA0rJaT9Mx4NIcptMvzd4h0BsRn2+gomdesirg=";`
