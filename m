From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-zfs-exporter
Date: Mon, 08 Aug 2022 13:54:04 +0000
Message-ID: <185575.c1208162041@nixpkgs.nixlore.dev>
In-Reply-To: <185575@nixpkgs.nixlore.dev>
References: <185575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185575#issuecomment-1208162041
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked but unfortunately the node exporter does not have the ability to expose datasets/pools properties as metrics.

Yes I am almost done with the derivation to include it, I'll submit a PR soon.
Since I'm also adding a nixos module to make it a systemd service (same as the other exporters) and provide some basic configuration knobs, is it ok to include it in the same PR as the derivation?
