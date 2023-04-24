From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: Add installBootloaderFiles option to allow only copying kernels and creating BLS entries
Date: Mon, 24 Apr 2023 14:45:49 +0000
Message-ID: <151370.c1520313153@nixpkgs.nixlore.dev>
In-Reply-To: <151370@nixpkgs.nixlore.dev>
References: <151370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151370#issuecomment-1520313153
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

updated the commit to reflect changes to nixpkgs master in the last year and a half. also added two more commits that I find useful, one to allow specifying the location where efi images get installed, and one specifically for secure boot setups (allowing users to specify the path of key and cert used to signing the kernel image).
