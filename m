From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd unit doesn't report IP traffic
Date: Thu, 19 Nov 2020 10:55:50 +0000
Message-ID: <104070.c730293419@nixpkgs.nixlore.dev>
In-Reply-To: <104070@nixpkgs.nixlore.dev>
References: <104070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104070#issuecomment-730293419
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try the updated VM test from https://github.com/NixOS/nixpkgs/pull/104094, but with non-unified cgroup hierarchy (so without the systemd changes introduced there)?

With cgroupsv2, IPAccounting should certainly work on a per-unit basis, and that test proves this.
