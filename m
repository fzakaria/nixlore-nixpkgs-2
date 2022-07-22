From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kanata: init at 1.0.5
Date: Fri, 22 Jul 2022 16:20:23 +0000
Message-ID: <182358.c1192737625@nixpkgs.nixlore.dev>
In-Reply-To: <182358@nixpkgs.nixlore.dev>
References: <182358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182358#issuecomment-1192737625
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A less technical user may ... download a kanata configuration from somewhere random

IMHO, nixpkgs users are not that less technical in general. But more security is also good.

I'm fine with both decisions.

Another question: if we gate `cmd` behind an option like `enableCmd`, is it worth providing another package in `all-packages.nix` like `kanata-with-cmd = callPackage ../tools/system/kanata { enableCmd = true; }`?
