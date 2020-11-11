From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell: Add hoogle option to developPackage
Date: Wed, 11 Nov 2020 02:39:14 +0000
Message-ID: <103061.c725091576@nixpkgs.nixlore.dev>
In-Reply-To: <103061@nixpkgs.nixlore.dev>
References: <103061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103061#issuecomment-725091576
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Such a test would involve import-from-derivation, is that permissible in nixpkgs?

Ah, good call.  

I guess you could always just mark it `__noChroot` and we could use it as a test that we run manually, but it would be unfortunate that we couldn't have it run by Hydra.
