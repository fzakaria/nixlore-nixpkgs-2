From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-snmp-exporter: 0.22.0 -> 0.25.0
Date: Sun, 14 Jan 2024 18:50:18 +0000
Message-ID: <251882.c1891039128@nixpkgs.nixlore.dev>
In-Reply-To: <251882@nixpkgs.nixlore.dev>
References: <251882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251882#issuecomment-1891039128
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt ah thank you for resolving the confusion, I also didn't check if it was indeed affected. I only checked that the dependency for 0.25.0 isn't and repurposed this PR.

In this case I'd just make this a regular update, drop the security label and add a small note to the 24.05 release notes about the breaking change. Also, I'll remove myself as maintainer here, as I'm not currently actively using the exporter.
