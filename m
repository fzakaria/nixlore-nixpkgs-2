From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Fri, 21 Aug 2020 20:23:48 +0000
Message-ID: <95901.c678477053@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-678477053
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading https://github.com/NixOS/nixpkgs/pull/48378, if nothing changed in the mean time, python should not be in the minimal closure unless using `systemd-boot` (due to the python generator).
Also I think people are slowly trying to replace `perl` in the core tools / closure, but its not there yet.
