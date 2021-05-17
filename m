From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OfBorg does not run nix-build -A tests
Date: Mon, 17 May 2021 20:33:14 +0000
Message-ID: <123369.c842619964@nixpkgs.nixlore.dev>
In-Reply-To: <123369@nixpkgs.nixlore.dev>
References: <123369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123369#issuecomment-842619964
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't make sense to build everything from `tests`. But we can always add the relevant tests to `passthru.tests`.
