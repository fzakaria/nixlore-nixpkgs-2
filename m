From: "tdemin" <tdemin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: releaseTools.debBuild doesn't seem to work anymore and should/maybe be removed.
Date: Sun, 10 Oct 2021 16:51:03 +0000
Message-ID: <134572.c939514857@nixpkgs.nixlore.dev>
In-Reply-To: <134572@nixpkgs.nixlore.dev>
References: <134572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134572#issuecomment-939514857
X-GitHub-Login: tdemin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be a bug introduced by #110628 by @prusnak. While most code got `lib` added to arglist, this didn't seem to get `pkgs/build-support/release/debian-build.nix`.

Maybe something could have been broken along with that?
