From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.acme: Only chmod/chown certificate files when changed.
Date: Sat, 15 Aug 2020 22:47:06 +0000
Message-ID: <95498.c674454623@nixpkgs.nixlore.dev>
In-Reply-To: <95498@nixpkgs.nixlore.dev>
References: <95498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95498#issuecomment-674454623
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've incorporated some reliable chown/chmodding into #91121, which means that permissions will always be what they should be when the postRun runs, and when KEY_CHANGED is true. I would appreciate a review/test on that PR to see if it fits your use case too.
