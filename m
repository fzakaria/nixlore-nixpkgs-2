From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc cross-compiles from i686 don't support LTO? (efibootmgr fails to cross-compile from i686)
Date: Sat, 06 Nov 2021 02:07:16 +0000
Message-ID: <143901.c962370907@nixpkgs.nixlore.dev>
In-Reply-To: <143901@nixpkgs.nixlore.dev>
References: <143901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143901#issuecomment-962370907
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Never mind, `efivar` is a reliable reproducer~~

~~Going to go ahead with the `stdenv.cc.hasLTO` strategy, happy to discuss alternatives here or in the upcoming PR.~~

efivar LTO seems broken for an unrelated reason (it's broken on x86_64 too), everything else seems to work fine with LTO on i686 (regardless of native or cross compilation). PR coming soon.
