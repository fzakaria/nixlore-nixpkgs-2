From: "mneiner" <mneiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_doesn=E2=80=99t_boot:_symbol_grub=5Fis=5Fshim=5Flock?= =?utf-8?q?=5Fenabled_not_found?=
Date: Thu, 20 Jul 2023 14:56:42 +0000
Message-ID: <243026.c1644078833@nixpkgs.nixlore.dev>
In-Reply-To: <243026@nixpkgs.nixlore.dev>
References: <243026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243026#issuecomment-1644078833
X-GitHub-Login: mneiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE
After installing grub 2:2.12rc1-1,  I ran the grub-install command with the  --disable-shim-lock option and rebuilt grub config. 

It worked. 

I don't secure boot, not sure why that option is necessary with the new grub, it's never been before.
