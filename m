From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix reproducibility of dbus interface xml
Date: Thu, 12 May 2022 14:09:05 +0000
Message-ID: <172675.c1125042358@nixpkgs.nixlore.dev>
In-Reply-To: <172675@nixpkgs.nixlore.dev>
References: <172675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172675#issuecomment-1125042358
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could we refrain from merging patches without having any input from the package maintainers in question? Especially if the PR was only open for 5 hours? Thanks.

agreed, there's no point in maintainers within the nix & codeowners if the actual maintainers don't have input

> We usually try to communicate with upstream to backport changes to the systemd-stable repository for these kind of things; as we try to keep the package as vanilla as possible as it reduces our maintenance burden.

Is it worth reverting and adding a cherry-pick commit to systemd-stable or leave it now the damage is done?
