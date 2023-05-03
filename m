From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 22:46:38 +0000
Message-ID: <229551.c1533847046@nixpkgs.nixlore.dev>
In-Reply-To: <229551@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#issuecomment-1533847046
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do wonder if it would benefit from organizing it without `mkYarnPackage` like how the `teams-for-linux` derivation does now (which is also an electron app that uses yarn)

That package does look a bit tidier.  I will attempt to redo this package following that pattern, and for heroic as well if that works out.
