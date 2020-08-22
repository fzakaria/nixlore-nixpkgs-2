From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 Feature freeze items
Date: Sat, 22 Aug 2020 18:56:31 +0000
Message-ID: <95475.c678678384@nixpkgs.nixlore.dev>
In-Reply-To: <95475@nixpkgs.nixlore.dev>
References: <95475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95475#issuecomment-678678384
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uh, it looks like we forgot about `loaOf` (issue https://github.com/NixOS/nixpkgs/issues/77189). We should really remove it now: it has been deprecated for since 20.03 and all the deprecated usages withing Nixpkgs should have been already fixed.
