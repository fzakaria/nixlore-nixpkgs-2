From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened profile may be setting unsuitable kernel parameters?
Date: Thu, 21 Jul 2022 19:26:53 +0000
Message-ID: <90704.c1191853262@nixpkgs.nixlore.dev>
In-Reply-To: <90704@nixpkgs.nixlore.dev>
References: <90704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90704#issuecomment-1191853262
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate on the above: the parameters (that were set by me, anyway) were based on KSPP recommendations *at that time* and assumed a vanilla kernel.

If we are now using a hardened patchset it seems prudent to also rely on their config defaults.  I see no particular reason to override them (and if that is needed we should probably try to change the hardened patchset upstream first).
