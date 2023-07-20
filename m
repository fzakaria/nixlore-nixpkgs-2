From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "deltachat-desktop: remove noop override"
Date: Thu, 20 Jul 2023 20:00:46 +0000
Message-ID: <244543.c1644522643@nixpkgs.nixlore.dev>
In-Reply-To: <244543@nixpkgs.nixlore.dev>
References: <244543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244543#issuecomment-1644522643
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Again, there is no build failure.

Edited the comment

> Deltachat-desktop relies on a specific version of libdeltachat because it needs to be compatible with the latter's jsonrpc API.

And reverting #242425 does exactly what you want
