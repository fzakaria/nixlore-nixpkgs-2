From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP nixos/opengl: move to hardware.drivers
Date: Sat, 15 Oct 2022 19:03:05 +0000
Message-ID: <158079.c1279810419@nixpkgs.nixlore.dev>
In-Reply-To: <158079@nixpkgs.nixlore.dev>
References: <158079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158079#issuecomment-1279810419
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated canonical driver path to be `/run/current-system/drivers` for the systemd tmpfile link but didn't update the nixpkgs references to `/run/opengl-driver/` for smoother user transition, as mentioned in the RFC discussion.
