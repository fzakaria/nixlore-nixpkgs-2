From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix Shell returns arm64 processor architecture on M1 Mac
Date: Mon, 29 Nov 2021 17:48:21 +0000
Message-ID: <147914.c981868913@nixpkgs.nixlore.dev>
In-Reply-To: <147914@nixpkgs.nixlore.dev>
References: <147914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147914#issuecomment-981868913
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to this issue this is normal on M1 machines:

>I can reproduce what you are seeing on our Macs on `11.2.3` and `11.3.1` - we get `arm64` / `arm` / `arm64` reliably back despite different shells and homebrew (or lack thereof) setups on each.

https://apple.stackexchange.com/questions/420452/running-uname-m-gives-x86-64-on-m1-mac-mini
