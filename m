From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gusmobile: init at unstable-2020-03-17
Date: Mon, 08 Feb 2021 12:17:55 +0000
Message-ID: <112245.c775105259@nixpkgs.nixlore.dev>
In-Reply-To: <112245@nixpkgs.nixlore.dev>
References: <112245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112245#issuecomment-775105259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am already a maintainer but it looks like I forgot to reference `maintainers.jb55` here. I always do this... annoying that there's no evaluation error at build time.

You need to turn on ``checkMeta = true;`` in ~/.config/nixpkgs/config.nix.
