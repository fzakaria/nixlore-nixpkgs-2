From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Badly rendered font for gtk apps on Plasma Wayland
Date: Thu, 03 Feb 2022 23:36:34 +0000
Message-ID: <155291.c1029501714@nixpkgs.nixlore.dev>
In-Reply-To: <155291@nixpkgs.nixlore.dev>
References: <155291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155291#issuecomment-1029501714
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like some kind of environment contamination. Try comparing the two processes’ environment (obtained using e.g. `strings /proc/$pid/environ | sort`).
