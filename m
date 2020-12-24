From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Tree sitter fetch all grammars
Date: Thu, 24 Dec 2020 16:21:44 +0000
Message-ID: <107514.c750921235@nixpkgs.nixlore.dev>
In-Reply-To: <107514@nixpkgs.nixlore.dev>
References: <107514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107514#issuecomment-750921235
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> neovim may require it for its 0.5 release.

As in, it would want a dependency?
Before we depend on it from within nixpkgs, I’d make sure the build we expose has a at least somewhat stable API that is easy to integrate. Right now the grammars only get a `$out/parser` executable, I don’t know if that is enough.
