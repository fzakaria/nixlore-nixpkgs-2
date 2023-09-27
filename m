From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa broke rendering in Chromium/Chrome/Electron
Date: Wed, 27 Sep 2023 23:11:14 +0000
Message-ID: <244742.c1738224239@nixpkgs.nixlore.dev>
In-Reply-To: <244742@nixpkgs.nixlore.dev>
References: <244742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244742#issuecomment-1738224239
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think Ubuntu worked around this by including the build version in some internal mesa version string. see https://bugs.launchpad.net/ubuntu/+source/mesa/+bug/2020604

I don't think that would work for us and I am mostly guessing from the thread because I couldn't find the actual code change in ***** launchpad.

Edit: confirmed by fedora https://bodhi.fedoraproject.org/updates/FEDORA-2023-84965ba750#comment-3162317
The workaround to bump the version number on rebuilds is not going to work for us.
