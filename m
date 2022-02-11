From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spice-gtk doesn't build on master: Python module pyparsing not found
Date: Fri, 11 Feb 2022 19:52:16 +0000
Message-ID: <159315.c1036565441@nixpkgs.nixlore.dev>
In-Reply-To: <159315@nixpkgs.nixlore.dev>
References: <159315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159315#issuecomment-1036565441
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping spice-gtk to v0.40 should fix this.

https://github.com/freedesktop/spice-gtk/tree/v0.40/subprojects
https://github.com/freedesktop/spice-common/blob/8a1961104974587883e5ac3ebf4bd057ac556d12/meson.build#L135
