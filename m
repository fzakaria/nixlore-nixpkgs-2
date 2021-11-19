From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland: 1.1.7 -> 1.1.9
Date: Fri, 19 Nov 2021 16:07:48 +0000
Message-ID: <138180.c974202690@nixpkgs.nixlore.dev>
In-Reply-To: <138180@nixpkgs.nixlore.dev>
References: <138180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138180#issuecomment-974202690
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well we've already missed the window to include this in the next release, so there is no rush on this. But once it does get merged, and everything appears to work properly, I don't see any problem with backporting it to 21.11. The only outstanding concern is @fabianhjr's comment above about the 495 series now being required, and so not working for older nvidia hardware.

Perhaps we'll have to add some logic to detect if a user is using the legacy driver and stick with 1.1.7 in that case. We may have to maintain more than one version after all.
