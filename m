From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: add package tests
Date: Tue, 13 Dec 2022 18:51:28 +0000
Message-ID: <205770.c1349515445@nixpkgs.nixlore.dev>
In-Reply-To: <205770@nixpkgs.nixlore.dev>
References: <205770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205770#issuecomment-1349515445
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It implies that overriding the `version` will work - but it won't, because it will still be using the old sha256, so either the github zip will fail to download because the hashes don't match, or, more likely, the incorrect zip will get pulled out of the nixpkgs binary cache (because it works by hash) and have the wrong name put on it.
