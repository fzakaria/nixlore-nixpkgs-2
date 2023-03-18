From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/acme: add option to delay renewal untill after other units
Date: Sat, 18 Mar 2023 20:12:42 +0000
Message-ID: <221363.c1474978360@nixpkgs.nixlore.dev>
In-Reply-To: <221363@nixpkgs.nixlore.dev>
References: <221363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221363#issuecomment-1474978360
X-GitHub-Login: icewind1991
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect that the only reason I ran into the issue was because the system is a raspberry pi with a non-persistent `/` so the clock is way out of sync at boot.

Most setups probably don't have a lot of clock drift at boot
