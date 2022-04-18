From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] webkitgtk: disable hardware acceleration
Date: Mon, 18 Apr 2022 01:14:20 +0000
Message-ID: <169058.c1101000163@nixpkgs.nixlore.dev>
In-Reply-To: <169058@nixpkgs.nixlore.dev>
References: <169058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169058#issuecomment-1101000163
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure hardware acceleration was always on on supported hardware, hence the various bug reports about it. Since disabling it will likely have significant impact on performance e.g. for people using Epiphany web browser, I would rather go with some less invasive method.
