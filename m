From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio, libcef: support aarch64
Date: Wed, 11 Aug 2021 01:06:11 +0000
Message-ID: <133428.c896416155@nixpkgs.nixlore.dev>
In-Reply-To: <133428@nixpkgs.nixlore.dev>
References: <133428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133428#issuecomment-896416155
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:

Context: This is a package that is broken on purpose in order to comply with a nonfree license and is not anything to do with my work.

----

I have redone the patch to also fix libcef so aarch64 can have a browser with its OBS, because it was not terribly hard and I was feeling like shaving yaks. @Hoverbear can you have another go at testing it?
