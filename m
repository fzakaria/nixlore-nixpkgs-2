From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Thu, 28 Sep 2023 07:37:01 +0000
Message-ID: <255810.c1738633775@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1738633775
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue could be that the packageOverrides aren't getting passed to pythonForBuild

Discorevee with a quick use of the reproducer and nix-diff that the `extraCertificateFiles` weren't overriden
