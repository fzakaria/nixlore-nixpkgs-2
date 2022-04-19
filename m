From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Underscores in `networking.hostName` leads to `nixos-rebuild switch` breaking X11 session
Date: Tue, 19 Apr 2022 12:26:33 +0000
Message-ID: <138962.c1102582225@nixpkgs.nixlore.dev>
In-Reply-To: <138962@nixpkgs.nixlore.dev>
References: <138962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138962#issuecomment-1102582225
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the RFC is very old and reality is that underscores are quite commonly in use on local networks.  It's also made worse by DHCP; you might e.g. get the undescored name dynamically, not just from (local) config.
