From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-desktop: add missing dependency xf86inputlibinput for mouse settings
Date: Fri, 17 Sep 2021 22:14:27 +0000
Message-ID: <137899.c922109990@nixpkgs.nixlore.dev>
In-Reply-To: <137899@nixpkgs.nixlore.dev>
References: <137899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137899#issuecomment-922109990
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your log is for 5.21.5 but it's now 5.22.4
Some informational output from cmake are removed in https://invent.kde.org/plasma/plasma-desktop/-/commit/8f2b38aeec93da0c20af3c1ca7dc6c4c75f4c6f1#9a2aa4db38d3115ed60da621e012c0efc0172aae_145_148

They don't matter. I tested this PR in nixos VM and the mouse setting works.
