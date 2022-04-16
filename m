From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sat, 16 Apr 2022 05:54:05 +0000
Message-ID: <126611.c1100581147@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-1100581147
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have
 * polkit -> pygobject -> cairo
 * gobject-introspection -> cairo
 * nixosTest -> xwininfo (nixos/modules/testing/test-instrumentation.nix)
