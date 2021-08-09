From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest stable and unstable sees sporadic reboots with watchdog enabled
Date: Mon, 09 Aug 2021 19:01:37 +0000
Message-ID: <131920.c895464832@nixpkgs.nixlore.dev>
In-Reply-To: <131920@nixpkgs.nixlore.dev>
References: <131920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131920#issuecomment-895464832
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg can you see if applying that attached patch to your kernel (via `boot.kernelPatches`) fixes this for you, and if so, see if it landed/will land in linux-stable?
