From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vector: 0.15.2 -> 0.16.1
Date: Fri, 27 Aug 2021 07:05:00 +0000
Message-ID: <135750.c906976823@nixpkgs.nixlore.dev>
In-Reply-To: <135750@nixpkgs.nixlore.dev>
References: <135750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135750#issuecomment-906976823
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of the tests failed: https://logs.nix.ci/?key=nixos/nixpkgs.135750&attempt_id=8b08ae81-d7a6-4175-80ac-a3fc0066c105

Looks like it failed to contact Grafana Cloud. I'm guessing they have a bug where their CI runner was allowed internet access? We'll have to patch this one out...
