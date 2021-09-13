From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.44.1 -> 0.45.1 and added aarch64 support
Date: Mon, 13 Sep 2021 23:37:49 +0000
Message-ID: <137703.r753343337@nixpkgs.nixlore.dev>
In-Reply-To: <137703@nixpkgs.nixlore.dev>
References: <137703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137703#pullrequestreview-753343337
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems okay to me. Please note having support for two architectures like this will break r-ryantm updates for this. If you later add an `passthru.updateScript` it would run that though.

Reviewed-by: ryantm <ryantm@users.noreply.github.com>
