From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vmware-workstation 17 does not start under (X)Wayland
Date: Fri, 25 Aug 2023 15:16:19 +0000
Message-ID: <250944.c1693526811@nixpkgs.nixlore.dev>
In-Reply-To: <250944@nixpkgs.nixlore.dev>
References: <250944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250944#issuecomment-1693526811
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further testing showed that Workstation does indeed work under a GNOME Wayland session, but still doesn't under Hyprland and presumably not under sway either.
Here is a strace from it: [vmware-strace-working.log](https://github.com/NixOS/nixpkgs/files/12440849/vmware-strace-working.log)

I couldn't find any noticable difference, except it seems like workstation isn't even trying to connect to the X socket in the not-working case?
