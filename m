From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "deltachat-desktop: remove noop override"
Date: Thu, 20 Jul 2023 19:58:52 +0000
Message-ID: <244543.c1644519593@nixpkgs.nixlore.dev>
In-Reply-To: <244543@nixpkgs.nixlore.dev>
References: <244543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244543#issuecomment-1644519593
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it make more sense to revert #242425 instead, since it is what caused the build failure?

Again, there is no build failure. Deltachat-desktop relies on a specific version of libdeltachat because it needs to be compatible with the latter's jsonrpc API.
