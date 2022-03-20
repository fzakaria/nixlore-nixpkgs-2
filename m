From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package pcmemtest
Date: Sun, 20 Mar 2022 02:57:36 +0000
Message-ID: <156884.c1073154779@nixpkgs.nixlore.dev>
In-Reply-To: <156884@nixpkgs.nixlore.dev>
References: <156884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156884#issuecomment-1073154779
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There we go, it loads via "linux ..." rather than "chainload ...`.

This is working, running pcmemtest on my machine, via grub. It definitely needs some love (mostly copied back from memtest86+ again) before it's ready. Not sure if I'll do this right now if someone else wants to finish it off: (thanks @evils of course) https://github.com/colemickens/nixpkgs/commit/feccba6f65bd9289e499f02fbcdd6a0fd49dbce7
