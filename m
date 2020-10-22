From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gstreamer: 1.16.2 -> 1.18.0
Date: Thu, 22 Oct 2020 22:46:59 +0000
Message-ID: <99345.r515171180@nixpkgs.nixlore.dev>
In-Reply-To: <99345@nixpkgs.nixlore.dev>
References: <99345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99345#pullrequestreview-515171180
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Pitivi seems to work fine when I rebase this branch + the `strictDeps` patch onto unstable.

Build logs look fine too, except for unknown meson flags `examples` in `ugly`, and `nvdec` and `nvenc` in `bad`.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
