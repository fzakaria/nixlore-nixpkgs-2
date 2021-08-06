From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] systemd v249
Date: Fri, 06 Aug 2021 15:13:03 +0000
Message-ID: <131618.c894328837@nixpkgs.nixlore.dev>
In-Reply-To: <131618@nixpkgs.nixlore.dev>
References: <131618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131618#issuecomment-894328837
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to document the current status: Bootup of graphical targets works but without graphical.target being the default multi-user.target is never reached. I'll have to spawn a VM with proper serial configuration outside of our NixOS test runners to debug this properly. Hopefully this weekend will be sufficient to find a solution to the actual issue.
