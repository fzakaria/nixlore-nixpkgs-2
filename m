From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry: build with libgpod
Date: Tue, 11 Oct 2022 08:43:08 +0000
Message-ID: <162952.c1274324193@nixpkgs.nixlore.dev>
In-Reply-To: <162952@nixpkgs.nixlore.dev>
References: <162952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162952#issuecomment-1274324193
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The way to install it:

environment.systemPackages = with pkgs; [ (strawberry.override { withIpod = true; }) ];

Take a look at:

https://github.com/peterhoeg/nixpkgs/tree/strawberry
