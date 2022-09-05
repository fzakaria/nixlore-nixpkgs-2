From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazarr: 1.0.3 -> 1.1.1
Date: Mon, 05 Sep 2022 10:25:07 +0000
Message-ID: <187158.c1236819144@nixpkgs.nixlore.dev>
In-Reply-To: <187158@nixpkgs.nixlore.dev>
References: <187158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187158#issuecomment-1236819144
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onny I added the source provenance, and bumped it to 1.1.1. To start bazarr you have to specify a writable location for the config like this `bazarr  --config '/var/lib/bazarr'` otherwise, it will try to write into nix store.
