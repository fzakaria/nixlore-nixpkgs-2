From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openconnect: hardcoded paths in vpnc script makes resolvconf is always using the fallback
Date: Mon, 25 Oct 2021 15:39:42 +0000
Message-ID: <105020.c951054676@nixpkgs.nixlore.dev>
In-Reply-To: <105020@nixpkgs.nixlore.dev>
References: <105020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105020#issuecomment-951054676
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it was fixed in https://github.com/NixOS/nixpkgs/pull/106465 (in unstable channel at the moment)
I tested it for `systemd-resolved` and comments say `resolvconf` is also fine. So closing the issue, but feel free to reopen/comment if the problem still exists.
