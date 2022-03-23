From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.42 -> 0.3.43
Date: Wed, 23 Mar 2022 10:46:12 +0000
Message-ID: <153658.c1076220388@nixpkgs.nixlore.dev>
In-Reply-To: <153658@nixpkgs.nixlore.dev>
References: <153658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153658#issuecomment-1076220388
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin release-21.11 and nixos-unstable have diverged a bit by now so it's probably easiest to just copy the current state of nixos-unstable into the stable branch (minus the change of defaulting to wireplumber instead of media-session). Remember that libcamera also needs to be updated.
