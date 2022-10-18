From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam error: bwrap: Can't chdir to /home/<username>: No such file or directory
Date: Tue, 18 Oct 2022 23:34:00 +0000
Message-ID: <196506.c1283136443@nixpkgs.nixlore.dev>
In-Reply-To: <196506@nixpkgs.nixlore.dev>
References: <196506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196506#issuecomment-1283136443
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...and confirmed.  I took an original copy of the steam script, replaced all of the `readlink -f` instances with `readlink -m` and now all of the errors have disappeared
