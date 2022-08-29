From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: 2.36.6 -> 2.36.7
Date: Mon, 29 Aug 2022 17:26:45 +0000
Message-ID: <188815.r1089089259@nixpkgs.nixlore.dev>
In-Reply-To: <188815@nixpkgs.nixlore.dev>
References: <188815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188815#pullrequestreview-1089089259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking at [commit log]https://github.com/WebKit/WebKit/compare/webkitgtk-2.36.6...webkitgtk-2.36.7), we might want to apply something like `fdo-backend-path.patch` also to `Source/WebKit/UIProcess/API/wpe/qt/WPEQtViewBackend.cpp` eventually. But that is not a regression and not sure if `WPEQtViewBackend` is even used.

Did not notice any other notable changes.

Did not test.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
