From: "xorwyrm" <xorwyrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Thu, 24 Nov 2022 02:26:17 +0000
Message-ID: <197254.c1325867852@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1325867852
X-GitHub-Login: xorwyrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to make a fork with this PR reverted due to any iterations made after it was merged failing to boot.

It might be a problem on my end, but I'm not sure. Without the PR everything works fine, but with it `/mnt-root/` is not created and therefore gives a "No such file or directory" error during stage 1, and a kernel panic related to the init process being killed if that error is ignored.
