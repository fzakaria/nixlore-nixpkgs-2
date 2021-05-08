From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] maintainers/scripts/haskell/hydra-report.hs: init
Date: Sat, 08 May 2021 14:33:48 +0000
Message-ID: <121713.c835385864@nixpkgs.nixlore.dev>
In-Reply-To: <121713@nixpkgs.nixlore.dev>
References: <121713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121713#issuecomment-835385864
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm concerned by the volume of requests this will issue against Hydra, and the amount of load it may cause. Ideally it would execute fewer, more efficient requests to Hydra. How many people do you anticipate will run this per week?
