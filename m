From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 16.2.10 -> 17.2.5
Date: Thu, 23 Mar 2023 21:00:48 +0000
Message-ID: <219493.c1481902059@nixpkgs.nixlore.dev>
In-Reply-To: <219493@nixpkgs.nixlore.dev>
References: <219493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219493#issuecomment-1481902059
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the ceph version, you might try to [unpin](https://github.com/NixOS/nixpkgs/blob/1b90d5e1f9dd0fa39427ad905bb6c351479f8418/pkgs/top-level/all-packages.nix#L6040) it from fmt_8. It may already work with the latest fmt (=fmt_9).
