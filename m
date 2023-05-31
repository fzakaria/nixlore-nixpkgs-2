From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add optional support for XOAUTH2 authentication method
Date: Wed, 31 May 2023 10:53:02 +0000
Message-ID: <235148.c1569964765@nixpkgs.nixlore.dev>
In-Reply-To: <235148@nixpkgs.nixlore.dev>
References: <235148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235148#issuecomment-1569964765
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only adds 0.1MiB of closure size to isync, so I think we should enable this by default, or even make it completely unconditional. The condition name is pretty unwieldy and only discoverable by reading the package expression, and if we enable it by default we'll get a version with support in the binary cache.
