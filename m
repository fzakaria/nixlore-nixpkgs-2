From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: mesonFlags: specify more targetPrefix'd binaries
Date: Thu, 18 Aug 2022 17:43:37 +0000
Message-ID: <183507.c1219763257@nixpkgs.nixlore.dev>
In-Reply-To: <183507@nixpkgs.nixlore.dev>
References: <183507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183507#issuecomment-1219763257
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, because now glib builds its tests, and lots of those tests involve building shared libraries.  Maybe I can get them to disable the tests if default_library=static.
