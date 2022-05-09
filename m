From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 3.0.11 -> 3.0.14
Date: Mon, 09 May 2022 06:53:32 +0000
Message-ID: <171722.c1120709699@nixpkgs.nixlore.dev>
In-Reply-To: <171722@nixpkgs.nixlore.dev>
References: <171722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171722#issuecomment-1120709699
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Of `efitools fwupd-efi gnu-efi ipxe refind sbsigntool systemd udev` (all packages that mention `gnu-efi`) only `refind` build is broken by the update. Should be fixed by https://sourceforge.net/p/refind/code/ci/10f838a4cd132a5595acaf3c54c15782151a61df/.

Proposed version update as https://github.com/NixOS/nixpkgs/pull/172137. We can reopen this PR for review when `refind` update gets merged to `master` -> `staging`.
