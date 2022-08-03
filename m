From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: follow profile updates when searching apps
Date: Wed, 03 Aug 2022 04:15:00 +0000
Message-ID: <118100.c1203462790@nixpkgs.nixlore.dev>
In-Reply-To: <118100@nixpkgs.nixlore.dev>
References: <118100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118100#issuecomment-1203462790
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to me that the patch is a little limited? It doesn't work with home-manager, would it not be better to special-case all links to /nix instead of special-casing system and user profiles?
