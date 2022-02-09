From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: fix packages.json.br for tarball
Date: Wed, 09 Feb 2022 22:33:18 +0000
Message-ID: <158548.c1034267190@nixpkgs.nixlore.dev>
In-Reply-To: <158548@nixpkgs.nixlore.dev>
References: <158548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158548#issuecomment-1034267190
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a regression between nix 2.5.1 and 2.6, in which the position is not rendered. I'll bisect nix to find it. Which is why unstable has 2.3k errors, and 21.11 has like 130
