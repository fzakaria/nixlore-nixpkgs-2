From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use U-Boot for the Raspberry Pi 4-specific image
Date: Sat, 09 Jan 2021 11:05:52 +0000
Message-ID: <97883.c757133139@nixpkgs.nixlore.dev>
In-Reply-To: <97883@nixpkgs.nixlore.dev>
References: <97883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97883#issuecomment-757133139
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though I can confirm that in Linux, something needs to be done for UART to work, one solution is `8250.nr_uarts=1` on the cmdline.

Adding only `8250.nr_uarts=1` indeed fixes my issue. The weird part is that network doesn't work without it.
