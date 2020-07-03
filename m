From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.debugpy: init at 1.0.0b12
Date: Fri, 03 Jul 2020 16:08:31 +0000
Message-ID: <91448.c653610084@nixpkgs.nixlore.dev>
In-Reply-To: <91448@nixpkgs.nixlore.dev>
References: <91448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91448#issuecomment-653610084
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MetaDark The build failure occurred when I was upgrading my system packages (not the cleanest environment) on the latest `nixos-unstable` channel. But after visiting the commit appearing to correspond to that point in the unstable channel, I cannot reproduce the failure in a fresh environment with nothing but Python 3 and `debugpy`. Everything appears to build fine.

I'll bring it up in the future if it comes up again and I figure out how to reproduce. Sorry for the noise.
