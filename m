From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Consume self-deploy's startAt attribute
Date: Thu, 03 Feb 2022 06:21:39 +0000
Message-ID: <157883.c1028639877@nixpkgs.nixlore.dev>
In-Reply-To: <157883@nixpkgs.nixlore.dev>
References: <157883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157883#issuecomment-1028639877
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking back on the code, it may also be worthwhile to make the minor change of gating the service's systemd dependency on `cfg.switchCommand` being "boot" if only for correctness' purpose.
