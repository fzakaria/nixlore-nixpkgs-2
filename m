From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sat, 12 Jun 2021 10:03:07 +0000
Message-ID: <126611.c860031353@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-860031353
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be completely orthogonal to your thoughts, but it appears to me that the `sphinx` application (as used by GHC's build process) is meant to be a pure command line application and hence should not have X11 dependencies, is that correct? So it seems appropriate to let it use a variant of librsvg/cairo/etc. that does not need X-stuff, right?
