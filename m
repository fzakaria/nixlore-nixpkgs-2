From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kde/plasma: 5.25.1 -> 5.25.2
Date: Wed, 06 Jul 2022 14:11:02 +0000
Message-ID: <179458.c1176271838@nixpkgs.nixlore.dev>
In-Reply-To: <179458@nixpkgs.nixlore.dev>
References: <179458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179458#issuecomment-1176271838
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what's the issue. The non-scoped packages are aliases to `plasma5Packages` scope, and both it and `libsForQt5` are aliases for the same scope, `libsForQt515`, so they're all the same scope and packages. Maybe it's a `nixpkgs-review` confusion when posting the results? Either way, I'm using these packages right now as my desktop, and everything seems to be working fine.
