From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update SILE to 0.11.0, bump Lua Penlight and Cassowary
Date: Tue, 07 Sep 2021 09:46:17 +0000
Message-ID: <136453.c914160411@nixpkgs.nixlore.dev>
In-Reply-To: <136453@nixpkgs.nixlore.dev>
References: <136453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136453#issuecomment-914160411
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also noticed that `autoconf` and `automake` are not needed anymore. We [talked about it a little bit in the past](https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-660182374) and now sile acts like all other packages.. I pushed this change as well.

Roger that. It is bad enough that autotools itself is a deep well of dark magic chaos, but I was also confused by what Nix means by including those as inputs. I guess you are right, since the source tarball release has everything baked in properly now they shouldn't be needed.
