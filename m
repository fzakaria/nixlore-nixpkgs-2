From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plover.dev: broken in nixos-unstable (master)
Date: Fri, 30 Oct 2020 03:08:56 +0000
Message-ID: <98069.c719143739@nixpkgs.nixlore.dev>
In-Reply-To: <98069@nixpkgs.nixlore.dev>
References: <98069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98069#issuecomment-719143739
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked that this issue still reproduces on master, and there are reports it reproduces on 20.09 too. @ttuegel: it does, via libsForQt514.callPackage + mkDerivationWith.
