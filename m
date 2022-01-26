From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide NSS modules globally, make nscd unnecessary (v2)
Date: Wed, 26 Jan 2022 13:47:23 +0000
Message-ID: <155655.c1022212822@nixpkgs.nixlore.dev>
In-Reply-To: <155655@nixpkgs.nixlore.dev>
References: <155655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155655#issuecomment-1022212822
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really what I'm trying to say here is that `/run/opengl-driver` and `/run/current-system/sw/lib/locale/locale-archive` are hacks that violate the spirit of Nix (hermeticism) and we should avoid making that problem bigger. With NSS modules it was kind of lucky that there is a mechanism (nscd) that allows us to get around the ABI issue.
