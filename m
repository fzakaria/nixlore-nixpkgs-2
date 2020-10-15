From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Thu, 15 Oct 2020 08:38:53 +0000
Message-ID: <100433.c708995132@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-708995132
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note seems alright for me :-)

Changing kernel versions requires users to make conscious effort (i.e. to modify some part of their configuration), so I consider `nixos-rebuild boot` instead of `nixos-rebuild switch` a natural order of things (and only doing `nixos-rebuild switch` with different kernel version yields that assertion useless).

Maybe we could add a warning (like `please don't forget to reboot`) for when someone does `nixos-rebuild switch` that changes kernel version?
