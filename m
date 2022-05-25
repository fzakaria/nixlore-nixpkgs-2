From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest: 5.17.9 -> 5.18
Date: Wed, 25 May 2022 12:24:51 +0000
Message-ID: <174091.c1137175076@nixpkgs.nixlore.dev>
In-Reply-To: <174091@nixpkgs.nixlore.dev>
References: <174091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174091#issuecomment-1137175076
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does ZFS already work with 5.18 or did I miss your PR about it?

I don't know.  But it doesn't matter because it's marked broken for 5.18, and `zfs.latestCompatibleLinuxPackages` is set to 5.17.
