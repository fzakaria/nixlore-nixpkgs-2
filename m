From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: add autoPatchelfIgnoreMissing
Date: Sat, 20 Jun 2020 12:47:39 +0000
Message-ID: <89718.c646990271@nixpkgs.nixlore.dev>
In-Reply-To: <89718@nixpkgs.nixlore.dev>
References: <89718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89718#issuecomment-646990271
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ignore missing what? I suggest appending something to the attribute that indicates what is missing.

@FRidh: I also found the naming a bit odd, but haven't found a better name that is to the point and also short. Something like `autoPatchelfIgnoreMissingSharedLibraryDependencies` clearly is a *bit* long and `apIgnoreMissingLibDeps` also sounds weird.

I think just "ignore missing" is okay in the context of autoPatchelf, since the only thing that could be missing are shared library dependencies. Maybe I'm missing something here, but what's the first thing that comes to your mind in this context and "something missing"?
