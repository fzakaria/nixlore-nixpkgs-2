From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest stable and unstable sees sporadic reboots with watchdog enabled
Date: Tue, 03 Aug 2021 10:29:58 +0000
Message-ID: <131920.c891731752@nixpkgs.nixlore.dev>
In-Reply-To: <131920@nixpkgs.nixlore.dev>
References: <131920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131920#issuecomment-891731752
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't been able to find anything elsewhere about this problem and re-enabling the watchdog consistently reproduces the problem. NixOS's systemd is customized - so maybe our customizations together with this change is what triggers it.

I would love to hear from others who are running with the watchdog. 

I'll set up a proper test environment to try this out. Need to get to the bottom of it.
