From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] anbox: fixes and upgrades
Date: Sat, 05 Jun 2021 05:28:59 +0000
Message-ID: <125600.c855186801@nixpkgs.nixlore.dev>
In-Reply-To: <125600@nixpkgs.nixlore.dev>
References: <125600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125600#issuecomment-855186801
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binderfs is only mounted when anbox is enabled, and I'm not sure if I fully understand, but it looks like previous ashmem vulnerabilities were at least mostly due to corrupting shared memory of other processes, which are at least partially sandboxed here, or not running at all if anbox isn't enabled.
