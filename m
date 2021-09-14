From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 14 Sep 2021 10:14:10 +0000
Message-ID: <135477.c919013349@nixpkgs.nixlore.dev>
In-Reply-To: <135477@nixpkgs.nixlore.dev>
References: <135477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135477#issuecomment-919013349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will fix all the python3Packages.google-* failures after this is merged to master. Will be probably multiple commits and updates. Same for everything maintained by the openstack team. But nothing that should block this PR any longer.

Please keep in mind that we did a mass python update with hundreds of updates. There will be some regressions and they will probably be fixed in the next days on master or at latest when the next nixos-unstable bump is and peoples config fails to build. The python ecosystem only has a limited amount of people and we simply cannot maintain all packages.
