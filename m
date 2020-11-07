From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: fix (noscript) extension startup
Date: Sat, 07 Nov 2020 10:02:51 +0000
Message-ID: <102622.c723426065@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622#issuecomment-723426065
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I had the same thought.
Especially since the issue here appears to **not just** be installation of the extension as I initially thought (even with enforcing it through policies `NoScript` appears broken after restarts).
I will look into using `FHSUserEnv` (or the more modern bubblewrap variant) eventually, but if someone wants to beat me to it, feel free to do so ;-)
