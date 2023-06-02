From: "AliasQli" <AliasQli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Fri, 02 Jun 2023 12:13:47 +0000
Message-ID: <223593.c1573639768@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1573639768
X-GitHub-Login: AliasQli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I simply forgot. But if you expose the plugins as derivations then we can use `overrideAttrs` and it would be simpler (to make an updated version of them).
