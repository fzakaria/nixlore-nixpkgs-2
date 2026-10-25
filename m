From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add U-Boot firmware environment tool package and tool configuration module
Date: Sun, 25 Oct 2026 19:07:28 +0000
Message-ID: <245511.r5644757906@nixpkgs.nixlore.dev>
In-Reply-To: <245511@nixpkgs.nixlore.dev>
References: <245511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245511#pullrequestreview-5644757906
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aside from the missing release note, LGTM.

I've been running this on one of my U-Boot machines for at least a year. I've used `fw_setenv` a few times with no issues.

My machine is an odd example where I actually do run both the env tools and the image tools on the target. Even so, this change integrated smoothly, because all I had to do was configure `programs.uboot-fwenv` and all my image scripts remained intact without adjustments.
