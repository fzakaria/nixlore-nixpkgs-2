From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Sun, 28 Jul 2024 13:17:19 +0000
Message-ID: <149692.c2254516518@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-2254516518
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone can find a reproducible test case after the ld64 upgrade, please reopen. If I have to do it, I’ll rewrite the recursion to remove it, but the larger default stack size should make this a non-issue now.

Closed via https://github.com/NixOS/nixpkgs/pull/307880.
