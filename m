From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tor-browser-bundle-bin: fix (noscript) extension startup
Date: Tue, 03 Nov 2020 12:40:57 +0000
Message-ID: <102622.c721092408@nixpkgs.nixlore.dev>
In-Reply-To: <102622@nixpkgs.nixlore.dev>
References: <102622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102622#issuecomment-721092408
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix the issue with `noscript`. Since its the only `addon` which got "lost" when firefox stopped sideloading from the installation directory, it probably won't do anything for other addons. So might not fix the linked issue fully.
