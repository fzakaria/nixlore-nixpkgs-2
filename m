From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libproxy: Make JavaScript optional
Date: Mon, 14 Jun 2021 03:54:04 +0000
Message-ID: <126558.c860344482@nixpkgs.nixlore.dev>
In-Reply-To: <126558@nixpkgs.nixlore.dev>
References: <126558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126558#issuecomment-860344482
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some grunt work to [add support for Duktape](https://github.com/libproxy/libproxy/pull/161) which will make the dependency tree much smaller. It's a bit ridiculous to pull in Rust (spidermonkey) or wait an entire day (webkitgtk) just for it to run simple PAC scripts.
