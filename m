From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight OSD on gnome is not showing up
Date: Mon, 10 Jul 2023 21:39:41 +0000
Message-ID: <209309.c1629767377@nixpkgs.nixlore.dev>
In-Reply-To: <209309@nixpkgs.nixlore.dev>
References: <209309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209309#issuecomment-1629767377
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. Would need to ask someone more knowledgeable.

One other variable that comes to mind is Linux kernel version. Could you try `boot.kernelPackages = pkgs.linuxPackages_latest;` NixOS option?
