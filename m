From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Tue, 27 Jun 2023 02:28:51 +0000
Message-ID: <121356.c1608619585@nixpkgs.nixlore.dev>
In-Reply-To: <121356@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#issuecomment-1608619585
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zhaofengli i rebased your patches against master, updated 2.2.0 -> 4.0.2, and implemented an updateScript. deployed to a Pinephone, and it's working as expected.

if you care to shepherd this PR through, feel free to pull my patches. i've left them unsquashed so that you can see what changes -- probably want to squash them before merging. i implemented `librewolf-pmos-mobile` to show that we got the `libName` stuff right -- probably not worth shipping it though: https://github.com/NixOS/nixpkgs/compare/master...uninsane:nixpkgs:firefox-pmos-mobile
