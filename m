From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.bleach: add missing dependency `packaging`
Date: Wed, 17 Jun 2020 17:20:40 +0000
Message-ID: <90678.c645510248@nixpkgs.nixlore.dev>
In-Reply-To: <90678@nixpkgs.nixlore.dev>
References: <90678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90678#issuecomment-645510248
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why `bleach` builds successfully on darwin with or without this patch, but does not build as a dependency of `nbconvert` without it. (see [#90629 (comment)](https://github.com/NixOS/nixpkgs/pull/90629#issuecomment-645467785))

code paths.... python won't issue ModuleImportErrors until something at runtime tries to do so. This wasn't present in bleach, but is present in nbconvert
