From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arm-trusted-firmware: tell Makefile how our C compilers are named
Date: Wed, 09 Aug 2023 00:10:19 +0000
Message-ID: <247922.c1670470821@nixpkgs.nixlore.dev>
In-Reply-To: <247922@nixpkgs.nixlore.dev>
References: <247922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247922#issuecomment-1670470821
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In what way? I was concerned that it wouldn't be expanded correctly, but it seems to. On the other hand, I don't think any of the targets actually use it, and it gets overridden in `armTrustedFirmwareTools`, where we want to build everything for the host platform.
