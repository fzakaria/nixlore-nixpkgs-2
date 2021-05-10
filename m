From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB: Unable to decrypt luks2 partitions
Date: Mon, 10 May 2021 21:02:22 +0000
Message-ID: <122449.c837336973@nixpkgs.nixlore.dev>
In-Reply-To: <122449@nixpkgs.nixlore.dev>
References: <122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122449#issuecomment-837336973
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds about right.

Deviating from `grub-install` may or may not be a problem in the long run. The main issue is that if we deviate, we have to maintain it! But as shown here, it looks like something makes it so `grub-install` does not work with your particular setup.

With that said, we are *already* somewhat deviating from upstream's expectations, since we generate the grub configuration directly, rather than use their tooling to generate the grub configuration.
