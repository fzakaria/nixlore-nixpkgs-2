From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 19:08:43 +0000
Message-ID: <122449.c837168336@nixpkgs.nixlore.dev>
In-Reply-To: <122449@nixpkgs.nixlore.dev>
References: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449#issuecomment-837168336
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now have a really hard question for you: do you know if your setup *should* be working with a standard, stock, as-shipped by upstream, GRUB2 build?

I'm not exactly trying to deflect this onto upstream... But really that's what I hope to achieve. Ideally we'd see that this is not an issue with our build or configuration.

Another thing that may be possible is that we're either not turning on a build option, or not including a specific module when "installing" GRUB.
