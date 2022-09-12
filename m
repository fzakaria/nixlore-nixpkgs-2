From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-08-25
Date: Mon, 12 Sep 2022 17:12:07 +0000
Message-ID: <188284.c1244041158@nixpkgs.nixlore.dev>
In-Reply-To: <188284@nixpkgs.nixlore.dev>
References: <188284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188284#issuecomment-1244041158
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just accidentally merged this. Looking at the overview it does not seem to block anything. 

> * [ ]  `python3*Packages.pycurl` on `aarch64-darwin` regressed, despite retrying many times.  The trace looks likely related to the openssl upgrades/pins.
>       https://hydra.nixos.org/build/188672968#tabs-buildsteps
>       I point it out because hundreds of packages depend on it.

We could disable the test file for aarch64-darwin to unblock it.
