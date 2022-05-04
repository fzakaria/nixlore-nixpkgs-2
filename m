From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lookatme: remove
Date: Wed, 04 May 2022 19:08:24 +0000
Message-ID: <170162.c1117713977@nixpkgs.nixlore.dev>
In-Reply-To: <170162@nixpkgs.nixlore.dev>
References: <170162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170162#issuecomment-1117713977
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @AmeerTaweel.

Also, since the package is so new, I don't think the throw is really necessary.

This feels kinda harsh but I guess it wasn't the intention that people start packaging _new_ python2 packages at this point.

FYI: since it did land in nixpkgs, it could be imported in a flake or using an overlay based on the revision(s) of nixpkgs where lookatme was available.
