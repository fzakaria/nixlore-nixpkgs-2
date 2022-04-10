From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.servefile: init at 0.5.3
Date: Sun, 10 Apr 2022 01:20:36 +0000
Message-ID: <147307.c1094153967@nixpkgs.nixlore.dev>
In-Reply-To: <147307@nixpkgs.nixlore.dev>
References: <147307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147307#issuecomment-1094153967
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have sandbox on and I am almost certain jon has, too because everything else on Linux is pretty unsupported.

Did you try if we could hard code the port here https://github.com/sebageek/servefile/blob/master/tests/test_servefile.py#L38-L39 ? It could be that https://github.com/sebageek/servefile/blob/master/tests/test_servefile.py#L31-L34 is not working in the sandbox.
