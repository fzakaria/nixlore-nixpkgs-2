From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus-lnd-exporter: init
Date: Thu, 11 Jun 2020 12:58:51 +0000
Message-ID: <89449.r428876513@nixpkgs.nixlore.dev>
In-Reply-To: <89449@nixpkgs.nixlore.dev>
References: <89449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89449#pullrequestreview-428876513
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think running the exporter as root in the test  or as a normal user anywhere else can be avoided by giving it access to the needed files specifying `ReadOnlyPaths` (or if necessary `ReadWritePaths`) in the service configuration.
(See `systemd.exec(5)`)

Otherwise this looks good to me :+1:
