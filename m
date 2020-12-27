From: "expelledboy" <expelledboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Sun, 27 Dec 2020 19:12:27 +0000
Message-ID: <107747.c751505142@nixpkgs.nixlore.dev>
In-Reply-To: <107747@nixpkgs.nixlore.dev>
References: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747#issuecomment-751505142
X-GitHub-Login: expelledboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or perhaps the `DYLD_LIBRARY_PATH` [needs to be set](https://github.com/maxhbr/myconfig/blob/beccc13e292450a382040a20f84a873a146fca35/nixpkgs/pkgs/development/libraries/science/math/itpp/default.nix)? Also another approach where they [copy the libs out](https://discourse.julialang.org/t/using-julia-with-nixos/35129/24) during build.

Hope this helps cause I am at a loss myself what is causing this, or what I have to change.
