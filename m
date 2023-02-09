From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Thu, 09 Feb 2023 12:03:46 +0000
Message-ID: <213896.c1424078194@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1424078194
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's great to send this agda update ahead, so we can fix the agda package set (which is often broken by the update). But I wouldn't want to merge it before agda on hackage/stackage/haskellPackages has updated in order to avoid version overrides, so I'd target this PR against `haskell-updates`, and merge it when the bump comes anyways. Is that a viable workflow as well?
