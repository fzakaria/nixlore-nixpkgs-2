From: "majestrate" <majestrate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lokinet: init at 0.9.9
Date: Sat, 25 Jun 2022 20:25:08 +0000
Message-ID: <175335.c1166356144@nixpkgs.nixlore.dev>
In-Reply-To: <175335@nixpkgs.nixlore.dev>
References: <175335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175335#issuecomment-1166356144
X-GitHub-Login: majestrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on the route poker issue, have you tried adding an

`ExecStartPre=/usr/bin/nm-online -s -q`

to lokinet.service?
if that alleviates the issue i may know the underlying cause.
