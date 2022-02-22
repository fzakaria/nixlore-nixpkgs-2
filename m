From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: only run iso and boot tests on stable branch
Date: Tue, 22 Feb 2022 09:14:25 +0000
Message-ID: <161070.c1047580091@nixpkgs.nixlore.dev>
In-Reply-To: <161070@nixpkgs.nixlore.dev>
References: <161070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161070#issuecomment-1047580091
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, decoupling ISOs from channels makes sense to me in principle.  I don't anticipate any use case for the ISO downloads to be that fresh.  They easily allow installing directly on any version/channel, so it's just about them not working properly (and security probably isn't so much an issue there).
