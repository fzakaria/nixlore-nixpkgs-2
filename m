From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strictDeps breaks libs in checkInputs
Date: Thu, 31 Mar 2022 22:50:19 +0000
Message-ID: <161570.c1085206660@nixpkgs.nixlore.dev>
In-Reply-To: <161570@nixpkgs.nixlore.dev>
References: <161570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161570#issuecomment-1085206660
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for being slow in responding.

> That would be very impractical. Notably, `foo.overrideAttrs (_: { doCheck = false; })` would not remove checkInputs from the build closure anymore.

Err I mean `check*` would still be conditional, but there would no longer be a temptation to put the things that are morally build inputs in native build inputs.
