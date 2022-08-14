From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: add nss to LD_LIBRARY_PATH
Date: Sun, 14 Aug 2022 06:26:26 +0000
Message-ID: <182069.c1214294900@nixpkgs.nixlore.dev>
In-Reply-To: <182069@nixpkgs.nixlore.dev>
References: <182069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182069#issuecomment-1214294900
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if it still doesn't work, could it be that the `dlopen()` is called from some library and not the main executable?  I vaguely remember there was something surprising around that.
