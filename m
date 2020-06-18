From: "pwetzel" <pwetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmail: add missing dependency (kdepim-addons)
Date: Thu, 18 Jun 2020 01:51:56 +0000
Message-ID: <90511.c645720784@nixpkgs.nixlore.dev>
In-Reply-To: <90511@nixpkgs.nixlore.dev>
References: <90511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90511#issuecomment-645720784
X-GitHub-Login: pwetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These work if you just put `kdeApplications.kdepim-addons` in `environment.systemPackages`, or at least that's why I think they work for me on 20.03 as it is? Maybe that shouldn't be necessary. Not sure anyone running kmail cares about an extra 11MiB in plugins.

Getting all of KDE installed has been something of a mystery to me. It seems like I shouldn't have to put  `kdeApplications.*` in `environment.systemPackages`, but that's the only answer I've seen.
