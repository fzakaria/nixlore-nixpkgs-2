From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: A volatile `/` (i.e. on a tmpfs) does not work with the systemd initrd and 9p mounts
Date: Fri, 07 Jul 2023 09:44:20 +0000
Message-ID: <240175.c1625148134@nixpkgs.nixlore.dev>
In-Reply-To: <240175@nixpkgs.nixlore.dev>
References: <240175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240175#issuecomment-1625148134
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a side note, we should consider using `systemd.volatile=` to implement volatile root with systemd stage 1.
