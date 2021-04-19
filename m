From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netatalk pulls in X11, even with environment.noXlibs
Date: Mon, 19 Apr 2021 00:52:00 +0000
Message-ID: <100997.c822100832@nixpkgs.nixlore.dev>
In-Reply-To: <100997@nixpkgs.nixlore.dev>
References: <100997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100997#issuecomment-822100832
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#101022 fixed the problem with pycairo it seems, ~however another dependency here via dbus has sprung up:~ 

All good now I think building with `noXLibs`. Thanks!
