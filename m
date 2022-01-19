From: "Ferdi265" <Ferdi265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipectl: 0.2.2 -> 0.3.0
Date: Wed, 19 Jan 2022 12:03:14 +0000
Message-ID: <155512.c1016401197@nixpkgs.nixlore.dev>
In-Reply-To: <155512@nixpkgs.nixlore.dev>
References: <155512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155512#issuecomment-1016401197
X-GitHub-Login: Ferdi265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually use the patch version for bugfixes, and the minor version for new features with no intended breaking changes. Once I'm comfortable switching to 1.0.0, major will be breaking changes, minor will be compatible features, patch will be bugfixes.

Technically, 0.3.0 changes the default temp directory, which might possibly be interpreted as not 100% compatible, but that is just pedantic nitpicking :)
