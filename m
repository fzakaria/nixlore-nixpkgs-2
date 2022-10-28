From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cython: restrict patch to python versions where the API exists
Date: Fri, 28 Oct 2022 16:26:19 +0000
Message-ID: <198302.c1295197710@nixpkgs.nixlore.dev>
In-Reply-To: <198302@nixpkgs.nixlore.dev>
References: <198302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198302#issuecomment-1295197710
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll probably want to target `staging` (or `python-updates`, if there's an open Python Updates PR, but I couldn't find one at a quick glance), because Cython is a transitive dependency of many many packages.

@ofborg build python311Packages.cypari2
