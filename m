From: "evalgrind" <evalgrind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: Blank black screen when booting into unstable ISO (minimal/plasma/gnome) after flashing with Rufus
Date: Fri, 28 Jul 2023 19:20:08 +0000
Message-ID: <245915.c1656210418@nixpkgs.nixlore.dev>
In-Reply-To: <245915@nixpkgs.nixlore.dev>
References: <245915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245915#issuecomment-1656210418
X-GitHub-Login: evalgrind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, upon deeper inspection the booting process seems to get hung up on loading `EFI/boot/bootx64.efi`. Thought this might narrow _something_.
