From: "S-NA" <S-NA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/install-grub: add classes to NixOS entry
Date: Mon, 06 Dec 2021 15:25:22 +0000
Message-ID: <122481.c986880660@nixpkgs.nixlore.dev>
In-Reply-To: <122481@nixpkgs.nixlore.dev>
References: <122481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122481#issuecomment-986880660
X-GitHub-Login: S-NA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had success testing this on GRUB2 on real hardware and GRUB1 via a VM.

I would not be against dropping this PR if someone wants to put the time toward a proper GRUB option. I personally do not have a use case for requiring more options though so I will not being taking that task any time soon, sorry. In addition if someone was to implement the GRUB option they would need to take care of the distinction between `menuentry` and `submenu`.

https://www.gnu.org/software/grub/manual/grub/grub.html#menuentry
