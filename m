From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 04:26:53 +0000
Message-ID: <209586.c1434087337@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#issuecomment-1434087337
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clearly I need to improve my git searching 😅

> You are right that Microsoft's Python Language Server has reached EOL. But I'd encourage you to completely separate any PR affecting it from any of the Palantir stuff.

This PR only affects the Microsoft language server. I only mentioned the Palantir language server in #209582 and #209585 because I wondered why they had a dependency on the wrong language server implementation.

> I also believe that it still has users in Nixpkgs, and remains a perfectly good language server, so I wouldn't be in a rush to remove it.

It's an unmaintained package built with an unmaintained SDK and running on an unmaintained runtime. I think that is a pretty good reason to remove it.

There is a maintained alternative, `python-lsp-server`, that users can migrate to.
