From: "i-like-noodles" <i-like-noodles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Thu, 08 Sep 2022 12:41:46 +0000
Message-ID: <189639.c1240664944@nixpkgs.nixlore.dev>
In-Reply-To: <189639@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#issuecomment-1240664944
X-GitHub-Login: i-like-noodles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Goddamnit, I messed up the rebase. All I wanted was to pull the version update you added. Git is too complicated.

On the bright side, the package now has the webui as optional and it depends on the version in the main package!

Yes, I just edit the sha256 to be invalid and then rebuild to get the updated ones for the yarnOfflineCache, there's probably a better way but I'm not smart enough clearly.
