From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitmask-vpn: init at 0.21.6
Date: Mon, 20 Sep 2021 06:13:16 +0000
Message-ID: <137247.c922660697@nixpkgs.nixlore.dev>
In-Reply-To: <137247@nixpkgs.nixlore.dev>
References: <137247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137247#issuecomment-922660697
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried before to get the apple_11_0 sdk on x86_64 without success.
only the "apple_sdk" attribute is available from `darwin` (can be verified in a repl), and that attribute resolve automatically to the old sdk for non aarch64 architecture. If I find a way to resolve this, I'll update here.
