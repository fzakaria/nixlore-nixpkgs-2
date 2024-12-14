From: "aqxa1" <aqxa1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: container dns not resolving
Date: Sat, 14 Dec 2024 04:16:36 +0000
Message-ID: <226365.c2542802848@nixpkgs.nixlore.dev>
In-Reply-To: <226365@nixpkgs.nixlore.dev>
References: <226365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226365#issuecomment-2542802848
X-GitHub-Login: aqxa1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround doesn't work with `networking.nftables.enable = true`:

     last 3 log lines:
       > ruleset.conf:59:15-15: Error: syntax error, unexpected +, expecting newline or semicolon
       > iifname podman+ udp dport { 53 } accept

Is there a way to escape the '+'?
