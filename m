From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: prefer verbose output when NIX_DEBUG set
Date: Fri, 27 May 2022 00:24:22 +0000
Message-ID: <174557.c1139169712@nixpkgs.nixlore.dev>
In-Reply-To: <174557@nixpkgs.nixlore.dev>
References: <174557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174557#issuecomment-1139169712
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not spam when `go mod vendor` breaks imo man_shrugging

The problem is that we add thousands of log lines which are 99.9% percent of the time not useful and significantly increase the log size. 

> A arg called something like `goModFlags` would be better

Having the option to set this when debugging is IMO a better and universal solution.
