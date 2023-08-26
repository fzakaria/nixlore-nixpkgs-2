From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 2.5.4 -> 3.0.0
Date: Sat, 26 Aug 2023 19:49:52 +0000
Message-ID: <250171.c1694490250@nixpkgs.nixlore.dev>
In-Reply-To: <250171@nixpkgs.nixlore.dev>
References: <250171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250171#issuecomment-1694490250
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This wasn't just a version bump, you broke `qutebrowser` for all platforms where `qt6` doesn't yet build.

A massively drastic change like that shouldn't be smuggled into nixpkgs in a PR which is labeled as a version bump.

Prior to this PR the expression supported both `qt5` and `qt6`.
