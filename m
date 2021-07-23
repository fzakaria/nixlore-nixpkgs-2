From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: code-server: please update from 3.8.0 -> 3.12.0
Date: Fri, 23 Jul 2021 21:19:27 +0000
Message-ID: <123546.c885919434@nixpkgs.nixlore.dev>
In-Reply-To: <123546@nixpkgs.nixlore.dev>
References: <123546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123546#issuecomment-885919434
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently trying to get 3.11.0 to work. The main issue appears to be an SSL error trying to fetch a fork of an NPM package from Git (since it isn't published to NPM).

https://github.com/cdr/code-server/blob/v3.11.0/lib/vscode/extensions/notebook-markdown-extensions/package.json#L49
