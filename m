From: "WickedSmoke" <WickedSmoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boron: init at 2.0.8
Date: Fri, 15 Jul 2022 17:40:56 +0000
Message-ID: <180865.c1185761712@nixpkgs.nixlore.dev>
In-Reply-To: <180865@nixpkgs.nixlore.dev>
References: <180865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180865#issuecomment-1185761712
X-GitHub-Login: WickedSmoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mauricio, there are some basics tests that can be run with "make -C test" in the checkPhase.

Also note that threads are disabled by default but should be enabled for a general purpose build.  See the dist/boron.spec for how this would be packaged for Fedora.  The static Boron library used by xu4 does have a number of features specifically disabled for security (see the boron target in [u4/dist/Makefile](https://github.com/xu4-engine/u4/blob/master/dist/Makefile))
