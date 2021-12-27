From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Network connectivity unstable with dhcpcd privsep enabled
Date: Mon, 27 Dec 2021 02:41:43 +0000
Message-ID: <152288.c1001299945@nixpkgs.nixlore.dev>
In-Reply-To: <152288@nixpkgs.nixlore.dev>
References: <152288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152288#issuecomment-1001299945
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae yes, [disabling dhcp](https://github.com/dlip/nixconfig/commit/3704f3b79c608d2597f945ad71fa3b7a2e653f41) seems to fix it, thanks. Is there something else we can do to ensure they work together or throw an error to stop users doing so?
