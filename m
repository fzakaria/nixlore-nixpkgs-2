From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/orphans: add utility functions to find orphan packages
Date: Wed, 10 Nov 2021 00:46:53 +0000
Message-ID: <145296.c964677420@nixpkgs.nixlore.dev>
In-Reply-To: <145296@nixpkgs.nixlore.dev>
References: <145296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145296#issuecomment-964677420
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's normal to stack overflow on really big package sets like pkgs and python3Packages.

I might implement a cycle tracker tomorrow
