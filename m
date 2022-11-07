From: "elohmeier" <elohmeier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] platformio: work around fallout from #194205
Date: Mon, 07 Nov 2022 05:53:37 +0000
Message-ID: <199027.c1305119725@nixpkgs.nixlore.dev>
In-Reply-To: <199027@nixpkgs.nixlore.dev>
References: <199027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199027#issuecomment-1305119725
X-GitHub-Login: elohmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built & tested successfully on aarch64-linux. You could also remove the `broken = stdenv.isAarch64` again which was accidentally re-added to core.nix (see #182042).
