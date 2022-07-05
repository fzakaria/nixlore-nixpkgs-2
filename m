From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.94.0 -> 4.95.0
Date: Tue, 05 Jul 2022 08:48:07 +0000
Message-ID: <179945.c1174791817@nixpkgs.nixlore.dev>
In-Reply-To: <179945@nixpkgs.nixlore.dev>
References: <179945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179945#issuecomment-1174791817
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I built it and tested by simple `lsof` invocations. Upstream changelog mentions removal of LSOF_CCDATE so the change in `no-build-info.patch` makes sense.
