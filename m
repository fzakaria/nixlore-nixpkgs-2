From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-language-server: remove
Date: Fri, 17 Feb 2023 03:15:01 +0000
Message-ID: <209586.r1302641455@nixpkgs.nixlore.dev>
In-Reply-To: <209586@nixpkgs.nixlore.dev>
References: <209586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209586#pullrequestreview-1302641455
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hang on, this looks confused.

On the one hand the PR description mentions a couple packages related to the old *Palantir* language server, while the package you're removing here is the Microsoft one.

The addition to `aliases.nix` appears to represent a similar confusion.

The Microsoft language server is still maintained and used, so please don't remove it. If it needs to be updated to use a later dotnet version we can deal with that in connection to #202572.
