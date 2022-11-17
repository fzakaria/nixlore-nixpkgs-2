From: "VAWVAW" <VAWVAW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luks initrd module segfaults with yubikey
Date: Thu, 17 Nov 2022 22:35:28 +0000
Message-ID: <200405.c1319296791@nixpkgs.nixlore.dev>
In-Reply-To: <200405@nixpkgs.nixlore.dev>
References: <200405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200405#issuecomment-1319296791
X-GitHub-Login: VAWVAW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem. My `/boot/crypt-storage/default` got wiped and `pbkdf2-sha512` segfaults when not enough arguments are provided.
