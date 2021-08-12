From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/*: add version to the name/store path of several buildFHSUserEnv packages
Date: Thu, 12 Aug 2021 21:45:53 +0000
Message-ID: <133591.c897988839@nixpkgs.nixlore.dev>
In-Reply-To: <133591@nixpkgs.nixlore.dev>
References: <133591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133591#issuecomment-897988839
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, indeed. I somehow missed that as I went through this.

I'll close this for now since it'd clearly break stuff.

Thanks for noticing / the heads up! I think having an option to put through `name | pname + version`, like is done with mkDerivation, and then defaulting the executable name to `pname` instead of `name` might end up making sense, but I'll have to try it first and see.
