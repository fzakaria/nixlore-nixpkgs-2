From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.13 -> 6.14
Date: Sat, 07 Aug 2021 19:21:06 +0000
Message-ID: <132453.c894696461@nixpkgs.nixlore.dev>
In-Reply-To: <132453@nixpkgs.nixlore.dev>
References: <132453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132453#issuecomment-894696461
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this change for four days now without any issues. It fixes a nasty bug where wineserver runs one core at full load even when idle after a while. https://bugs.winehq.org/show_bug.cgi?id=51319
