From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.1p1 -> 9.2p1
Date: Tue, 14 Feb 2023 10:49:12 +0000
Message-ID: <214196.c1429516767@nixpkgs.nixlore.dev>
In-Reply-To: <214196@nixpkgs.nixlore.dev>
References: <214196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214196#issuecomment-1429516767
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force-pushed to replace the known vulns of the hpn packge with a patch.

@ofborg build openssh openssh_hpn openssh.passthru.tests
@ofborg test openssh
