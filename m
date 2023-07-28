From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: regression: Blank black screen when booting into unstable ISO (minimal/plasma/gnome) after flashing with Rufus
Date: Fri, 28 Jul 2023 17:56:50 +0000
Message-ID: <245915.c1656109904@nixpkgs.nixlore.dev>
In-Reply-To: <245915@nixpkgs.nixlore.dev>
References: <245915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245915#issuecomment-1656109904
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only supported method of using the ISO is to copy byte-for-byte on the media.

There are loads of reasons it is hard to support other schemes, mainly because they have to work around distro idiosyncrasies to actually achieve what they do.

Can you verify that it works when using e.g. etcher or win32imager (assuming you can't use `dd`)?
