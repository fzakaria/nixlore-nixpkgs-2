From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3packages.sip: 4.19.24 -> 5.5.0.dev2010041444
Date: Sat, 10 Oct 2020 07:40:39 +0000
Message-ID: <100129.c706505598@nixpkgs.nixlore.dev>
In-Reply-To: <100129@nixpkgs.nixlore.dev>
References: <100129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100129#issuecomment-706505598
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pyqt5 configure and build instructions are not really up to date. They say

> Prior to the release of SIP v5 the only way to build PyQt5 (and related projects) was based on a configure.py script. This method is now deprecated and will be removed when SIP v6 is released (which is expected to be mid-2020).

however, don't offer any other method (the configuration file needs to be passed to `configure.py`.
