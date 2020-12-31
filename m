From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3packages.sip: 4.19.24 -> 5.5.0.dev2010041444
Date: Thu, 31 Dec 2020 08:22:53 +0000
Message-ID: <100129.c752886085@nixpkgs.nixlore.dev>
In-Reply-To: <100129@nixpkgs.nixlore.dev>
References: <100129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100129#issuecomment-752886085
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SIp 5 indeed seems much simpler to install. pyqt5 however also needs to be upgraded.

> You can check this branch, where sip5 is added as new package, while sip stays at version 4, and calibre5 builds successfully.

We cannot have multiple versions of sip in `python-packages.nix`, because it may cause conflicts. It is however fine if the sip 5 package for now is private to calibre.
