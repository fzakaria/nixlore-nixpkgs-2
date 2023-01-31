From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 31 Jan 2023 23:06:33 +0000
Message-ID: <209870.c1411196092@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411196092
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That depends a lot on what exactly `dealt with fallout from https://github.com/NixOS/nixpkgs/pull/213185.` means. The rebase is making it hard to tell. Can that be elaborated?

I admit I am still getting the hang of Ofborg and see that it does indeed build the stdenv, but the fact that patch exists really says to me there is something wrong. I don't think either version should be patched. Maybe this is something we just have to suffer with for a little bit during the bootstrap process (though then is it really any better than the situation with `libgcc_s.so` and does it actually meet our goals?) but I don't want to spin up Hydra and find out it breaks a lot of random things.
