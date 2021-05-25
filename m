From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Nikola: disable failing test
Date: Tue, 25 May 2021 20:33:27 +0000
Message-ID: <124320.c848240918@nixpkgs.nixlore.dev>
In-Reply-To: <124320@nixpkgs.nixlore.dev>
References: <124320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124320#issuecomment-848240918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> you'll need to remove `broken = stdenv.isDarwin;` from meta

I tried that but removed the commit doing so again. As @risicle mentioned watchdog doesn't build on Darwin so there's no point in trying.

> Should we be running round disabling loads of tests rather than fixing the apparently buggy libxml2 2.9.12?

Is that still an option for 21.05?
