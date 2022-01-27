From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacious: add support for GTK2
Date: Thu, 27 Jan 2022 04:02:31 +0000
Message-ID: <155396.c1022826235@nixpkgs.nixlore.dev>
In-Reply-To: <155396@nixpkgs.nixlore.dev>
References: <155396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155396#issuecomment-1022826235
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> But I would at least review the enableParallelBuilding part.

I was mistaken, correct. cmake and ninja set it to true by default, not mkDerivation on its own.

That being said, if you want to improve the build situation, I'll strongly recommend switching to meson & ninja instead of autotools.

It should be as easy as adding them both to `nativeBuildInputs`.
