From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2.pkgs.cryptography: Fix CVE-2020-25659
Date: Fri, 04 Dec 2020 13:15:28 +0000
Message-ID: <105865.c738777956@nixpkgs.nixlore.dev>
In-Reply-To: <105865@nixpkgs.nixlore.dev>
References: <105865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105865#issuecomment-738777956
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This patch is from Ubuntu 20.04's backport.

A link to the source would've been nice:
https://git.launchpad.net/ubuntu/+source/python-cryptography/tree/debian/patches/CVE-2020-25659.patch?h=ubuntu/focal-security

> As this fixes NixOps I feel like this is very urgent, hence I'm merging it quickly.

Not really urgent (at least IMO). NixOps was only depending on an insecure package (i.e. not broken), this was known in advance, and Jon notified upstream well in advance (https://github.com/NixOS/nixops/issues/1242#issuecomment-719111913).

This fix is obviously nice (thanks for that!) but I don't find it urgent given no one cared before.
