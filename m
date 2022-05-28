From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antora: replace site-generator-default with site-generator
Date: Sat, 28 May 2022 23:16:44 +0000
Message-ID: <155128.c1140342247@nixpkgs.nixlore.dev>
In-Reply-To: <155128@nixpkgs.nixlore.dev>
References: <155128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155128#issuecomment-1140342247
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last I remember, it works. However, it cant be merged because of the conflict in node-packages.nix. Note because of how node2nix works (or maybe how nixpkgs uses it), this file takes a long time to regenerate and be reviewed.

Personally, I initially switched to just using node2nix to generate a smaller package set (just with antora and other things I need). However, later I switched to just using npm directly where needed to get antora because of node2nix nodejs16 issues.

tldr: it works however I've switched to using a smaller package set/using npm directly
