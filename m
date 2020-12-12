From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sat, 12 Dec 2020 19:55:39 +0000
Message-ID: <104810.c743807518@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-743807518
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated more, and I think the patches we have were updated correctly. At least, I can't find any changes that weren't migrated to the new version. The changes I found (above) seem some components like KDED are now meant to be activated by D-Bus. That might be the problem, but if it is I would still expect to see log entries about the failures, and we don't see that.
