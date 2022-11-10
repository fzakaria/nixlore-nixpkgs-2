From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.5 -> 251.7
Date: Thu, 10 Nov 2022 13:01:19 +0000
Message-ID: <199618.c1310246255@nixpkgs.nixlore.dev>
In-Reply-To: <199618@nixpkgs.nixlore.dev>
References: <199618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199618#issuecomment-1310246255
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Revert "Fix issue with system time set back"` This commit has already been backported in v251.7 as833ad5f950d5, so we should be good.

OTOH, there was a v251.8 tagged a couple of days ago that contains other fixes we might want, I guess we can upgrade at some point...
