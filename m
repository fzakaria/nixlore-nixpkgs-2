From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: 0.9.0 -> 0.10.0
Date: Sat, 03 Jul 2021 08:19:36 +0000
Message-ID: <127288.c873368277@nixpkgs.nixlore.dev>
In-Reply-To: <127288@nixpkgs.nixlore.dev>
References: <127288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127288#issuecomment-873368277
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h the tool itself is not broken on darwin, you just need to add overrides to build your projects on darwin with it.
Since the tool is not broken and the behavior did not change from 0.9 to 0.10, can we agree that merging it is better than not?
My thinking is that it gives a more up to date version to most users, and that darwin users should already know what they are getting into.
