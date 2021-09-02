From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.prisma: init at 2.30.0
Date: Thu, 02 Sep 2021 19:38:35 +0000
Message-ID: <135934.c911996976@nixpkgs.nixlore.dev>
In-Reply-To: <135934@nixpkgs.nixlore.dev>
References: <135934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135934#issuecomment-911996976
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I think we need another npm package packaged to nix:

https://www.npmjs.com/package/@prisma/client

This has a dependency to the query-engine binary (for now) and to the libquery_engine.so.node for the nApi feature.
