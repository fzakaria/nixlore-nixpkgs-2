From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] logrotate: cleanup legacy options
Date: Sun, 05 Jun 2022 12:53:17 +0000
Message-ID: <164169.c1146799412@nixpkgs.nixlore.dev>
In-Reply-To: <164169@nixpkgs.nixlore.dev>
References: <164169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164169#issuecomment-1146799412
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

22.05 is out -- I've rebased this so we can get rid of the compat logrotate code as promised :)

Changes since previous version:
- I've had to fix old release notes (can't link to no-longer existing options, tests failed) and added a note for removal in new one.
- added `mkRemovedOptionModule` for config/extraConfig/paths


cc @aanderse @Artturin
