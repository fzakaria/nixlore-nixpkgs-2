From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.typer does not support click v8
Date: Sat, 28 Aug 2021 21:23:25 +0000
Message-ID: <129479.c907691372@nixpkgs.nixlore.dev>
In-Reply-To: <129479@nixpkgs.nixlore.dev>
References: <129479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129479#issuecomment-907691372
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a version of typer in my NUR that uses some WIP changes to support click v8 (see https://github.com/tiangolo/typer/pull/302) and disables the tests to sidestep remaining issues: https://github.com/graham33/nur-packages/blob/master/pkgs/typer/default.nix

With that I was able to get a build that I could use with nixos master for some downstream dependencies I needed (authcaptureproxy for homeassistant).  HTH
