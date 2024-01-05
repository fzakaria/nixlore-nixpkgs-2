From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/no-x-libs: fix build packages
Date: Fri, 05 Jan 2024 17:51:51 +0000
Message-ID: <258812.c1879050395@nixpkgs.nixlore.dev>
In-Reply-To: <258812@nixpkgs.nixlore.dev>
References: <258812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258812#issuecomment-1879050395
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a config that broke on 23.11, but worked fine on 23.05 for a headless machine connected to a speaker (because of alsa-utils -> pipewire -> ... -> gtk3) and is only for the minimal profile relevant, so I'm scheduling this for a backport.
