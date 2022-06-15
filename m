From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to rebuild on Raspberry PI4 b+, caused by `bootloader` related options, after recently upgraded
Date: Wed, 15 Jun 2022 14:20:02 +0000
Message-ID: <173948.c1156536518@nixpkgs.nixlore.dev>
In-Reply-To: <173948@nixpkgs.nixlore.dev>
References: <173948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173948#issuecomment-1156536518
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same issue because `boot.loader.generic-extlinux-compatible.enable = true;` was set in my configuration. Removing it fixed the issue.
