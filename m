From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-auth-oauthlib: fix build on darwin
Date: Mon, 05 Dec 2022 23:01:05 +0000
Message-ID: <204589.c1338294306@nixpkgs.nixlore.dev>
In-Reply-To: <204589@nixpkgs.nixlore.dev>
References: <204589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204589#issuecomment-1338294306
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not enable local networking instead?

That'd be a fine option, however, there are no network namespaces on darwin, so the test would not be isolated.
