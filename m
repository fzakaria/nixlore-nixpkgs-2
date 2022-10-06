From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Thu, 06 Oct 2022 08:39:30 +0000
Message-ID: <193929.c1269594392@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929#issuecomment-1269594392
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YorikSar Thanks for the insights!

Still, I think there is no point of re-inventing the wheel on partitioning. For instance, the [Gentoo](https://wiki.gentoo.org/wiki/Handbook:AMD64/Installation/Disks) and [ArchLinux](https://wiki.archlinux.org/title/partitioning) wikis have plenty of generic information. (Back when I started on NixOS I used them exclusively, to great success.) We may as well just link to those and only keep in the manual what's specific about NixOS.
