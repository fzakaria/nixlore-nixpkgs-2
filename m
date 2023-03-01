From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etesync-dav: fix broken dependancies
Date: Wed, 01 Mar 2023 16:49:22 +0000
Message-ID: <216987.c1450472189@nixpkgs.nixlore.dev>
In-Reply-To: <216987@nixpkgs.nixlore.dev>
References: <216987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216987#issuecomment-1450472189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't necessarily need to follow upstreams version pins unless there a breakages. Flask major updates are always a good source for those and require several downgrades, so it is quite common to downgrade the flask things.
