From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Mon, 15 May 2023 10:52:11 +0000
Message-ID: <231989.c1547630683@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1547630683
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for packaging this @fsagbuya, it is really useful in the lab =)

A few notes:
  * Not sure if mandatory, but it seems to be more customary to add `pytestCheckHook` to inputs rather then importing pytest and overriding `checkPhase` directly. 
  * I'm not sure `watchdog` is required as an input, it does not seem to be referenced in the sources...
  * You usually do not need to import `pip` directly but only `setuptools`

I'm new to python packaging in nix though, so take this with a grain of salt.
