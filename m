From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.soco fails to build
Date: Tue, 09 Mar 2021 01:16:00 +0000
Message-ID: <115466.c793233991@nixpkgs.nixlore.dev>
In-Reply-To: <115466@nixpkgs.nixlore.dev>
References: <115466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115466#issuecomment-793233991
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken due to python updates for CVE-2021-23336 (https://bugs.python.org/issue42967, https://github.com/SoCo/SoCo/issues/810).

We should probably just backport 0.21.2 from master.
