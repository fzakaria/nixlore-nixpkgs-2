From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bandwidth: fix build on darwin, fix license, adopt
Date: Sun, 25 Oct 2020 08:10:05 +0000
Message-ID: <101522.c716109693@nixpkgs.nixlore.dev>
In-Reply-To: <101522@nixpkgs.nixlore.dev>
References: <101522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101522#issuecomment-716109693
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Good point - with some more fixes, this is now cross-compilable. Should be testable via e.g. `pkgsCross.gnu32.bandwidth`.
