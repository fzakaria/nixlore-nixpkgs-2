From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cfssl: use systemd StateDirectory to provision the data directory
Date: Sat, 05 Feb 2022 10:19:37 +0000
Message-ID: <158167.r873921241@nixpkgs.nixlore.dev>
In-Reply-To: <158167@nixpkgs.nixlore.dev>
References: <158167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158167#pullrequestreview-873921241
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks reasonable. wonder whether it'd make sense to run `systemd-analyze verify` over all unit files we generate in a system closure.

Reviewed-by: pennae <pennae@users.noreply.github.com>
