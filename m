From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matomo: point path.geoip2 outside of the nix store.
Date: Wed, 16 Jun 2021 17:50:18 +0000
Message-ID: <100617.r685474579@nixpkgs.nixlore.dev>
In-Reply-To: <100617@nixpkgs.nixlore.dev>
References: <100617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100617#pullrequestreview-685474579
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

This is needed when setting up geolocation from the UI, but also if one downloads GeoIP2 databases in `/var/lib/matomo/misc` (I do that with a custom systemd service but #121145 can certainly work too now).

Reviewed-by: ThibautMarty <ThibautMarty@users.noreply.github.com>
