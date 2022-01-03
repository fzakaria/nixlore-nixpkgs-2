From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinta: 1.7.1 -> 2.0
Date: Mon, 03 Jan 2022 20:03:52 +0000
Message-ID: <153364.c1004325165@nixpkgs.nixlore.dev>
In-Reply-To: <153364@nixpkgs.nixlore.dev>
References: <153364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153364#issuecomment-1004325165
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had the same issue with ryujinx when packaging that, where adding gobject-introspection to buildInputs fixed it. When building it on master I get the exact same issue as this package, it seems like a regression. That fixes also doesn't seem to work for this PR.

Maybe we should open an issue to fix it and ping, don't know, Gnome maintainers? Since this is the second time I had this issue.
