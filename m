From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporal-cli: Fix Darwin builds with sandbox enabled
Date: Tue, 11 Jul 2023 18:43:50 +0000
Message-ID: <242721.c1631333181@nixpkgs.nixlore.dev>
In-Reply-To: <242721@nixpkgs.nixlore.dev>
References: <242721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242721#issuecomment-1631333181
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tjni I cannot reproduce either succeeding with only `__darwinAllowLocalNetworking = true`, they both have the same dep that causes the `/etc/protocols` access failure.
