From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: disable failing test `test.fileclone` on aarch64-darwin
Date: Sun, 11 Jun 2023 04:08:51 +0000
Message-ID: <237145.c1586005105@nixpkgs.nixlore.dev>
In-Reply-To: <237145@nixpkgs.nixlore.dev>
References: <237145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237145#issuecomment-1586005105
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it built fine on ofborg.

* Is this a flaky test?
* Should we disable this on aarch64 only, not x86_64-darwin?
* Any upstream info? Or is it Nix-specific?
