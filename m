From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] monero{,-gui}: 0.16.0.3 -> 0.17.0.1
Date: Wed, 07 Oct 2020 00:52:29 +0000
Message-ID: <99662.r503454785@nixpkgs.nixlore.dev>
In-Reply-To: <99662@nixpkgs.nixlore.dev>
References: <99662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99662#pullrequestreview-503454785
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks all good, aarch64 too.

EDIT: actually no. Looks like monero-gui is trying to use the in-tree version of randomx and failing to build it on aarch64.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
