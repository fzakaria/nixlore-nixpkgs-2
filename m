From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: fix cross compilation
Date: Thu, 11 Feb 2021 05:41:08 +0000
Message-ID: <112695.c777214899@nixpkgs.nixlore.dev>
In-Reply-To: <112695@nixpkgs.nixlore.dev>
References: <112695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112695#issuecomment-777214899
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh oops, I only tried a cross build but didn't test the native build. `gobject-introspection` is also needed in `buildInputs` now that `strictDeps` is enabled.

Tomorrow I'll try to see if it can build with `gobject-introspection` using the latest version. Thanks! :smile:
