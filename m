From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.26 -> 1.11.5
Date: Mon, 03 Apr 2023 11:40:06 +0000
Message-ID: <221670.c1494165773@nixpkgs.nixlore.dev>
In-Reply-To: <221670@nixpkgs.nixlore.dev>
References: <221670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221670#issuecomment-1494165773
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>we should have derivations for all versions of a package

No, that's not how it should work. If Nixpkgs held all versions of all packages it would be ridiculously big. It's already big enough while holding only the most recent versions. If people need a specific version they should indeed just override, or ping `nixpkgs` they use to a specific commit or a fork they've created.
