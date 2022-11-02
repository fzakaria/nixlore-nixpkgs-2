From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Set CONFIG_NO_HZ_FULL=y.
Date: Wed, 02 Nov 2022 20:19:57 +0000
Message-ID: <198666.c1301180731@nixpkgs.nixlore.dev>
In-Reply-To: <198666@nixpkgs.nixlore.dev>
References: <198666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198666#issuecomment-1301180731
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke i686 linux and is blocking `nixos-unstable` channel (from getting the openssl update BTW).
