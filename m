From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtox: Fix compilation on darwin
Date: Wed, 09 Dec 2020 19:17:36 +0000
Message-ID: <105065.c741990693@nixpkgs.nixlore.dev>
In-Reply-To: <105065@nixpkgs.nixlore.dev>
References: <105065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105065#issuecomment-741990693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build failures rise up because qtox was broken before. Some of them are because libmodplug does not build which is supposed to be fixed in #106430. Also there are currently many rebuilds for darwin so I am going to merge this as is and fix the now revealed and already broken packages on master a later time.
