From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create patched versions of python packaging tools to avoid version checks
Date: Thu, 10 Feb 2022 18:29:31 +0000
Message-ID: <158892.c1035294087@nixpkgs.nixlore.dev>
In-Reply-To: <158892@nixpkgs.nixlore.dev>
References: <158892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158892#issuecomment-1035294087
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you want that `buildPython*` has an option to disable version checks altogether?

I would like for that to be the default, as there a lot of patching done as it's not expect to explicitly disable it.

> pip already supports this when building a wheel, and so does build https://github.com/NixOS/nixpkgs/pull/105714.

Sure, but setuptools and other pep517 tools also do their own version checking. I was referring to these. and making pip always disabled by default.
