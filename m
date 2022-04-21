From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: Fortran: disable stackprotector hardening on darwin aarch64
Date: Thu, 21 Apr 2022 16:35:06 +0000
Message-ID: <151983.c1105450249@nixpkgs.nixlore.dev>
In-Reply-To: <151983@nixpkgs.nixlore.dev>
References: <151983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151983#issuecomment-1105450249
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the new log: https://gist.github.com/ConnorBaker/5cc0d529d73e2e3f65cb281c41278b2e.

It's long (20,000+ lines) and the gist is truncated in the web view.

238 failed, hung in the same place on openmoji.

I set up my nix.conf to show the last 100 lines instead of the last 10. Let me know if you want the full logs from any of the failures.
