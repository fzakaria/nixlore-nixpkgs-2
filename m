From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filesystems: add syntax to /etc/fstab header
Date: Thu, 03 Dec 2020 17:30:30 +0000
Message-ID: <105786.c738163861@nixpkgs.nixlore.dev>
In-Reply-To: <105786@nixpkgs.nixlore.dev>
References: <105786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105786#issuecomment-738163861
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you need to know the syntax? This really shouldn't be edited manually, in the first place.

I've been wondering for a while why NixOS even generates a `/etc/fstab` instead of systemd mount units.
