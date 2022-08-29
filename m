From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.36.6 -> 2.36.7
Date: Mon, 29 Aug 2022 22:09:56 +0000
Message-ID: <188815.c1230916775@nixpkgs.nixlore.dev>
In-Reply-To: <188815@nixpkgs.nixlore.dev>
References: <188815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188815#issuecomment-1230916775
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking at [commit log][WebKit/WebKit@webkitgtk-2.36.6...webkitgtk-2.36.7](https://github.com/WebKit/WebKit/compare/webkitgtk-2.36.6...webkitgtk-2.36.7)), we might want to apply something like `fdo-backend-path.patch` also to `Source/WebKit/UIProcess/API/wpe/qt/WPEQtViewBackend.cpp` eventually. But that is not a regression and not sure if `WPEQtViewBackend` is even used.

That file is not even part of the webkitgtk distribution.
