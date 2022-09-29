From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: Fix release.nix tests evaluation
Date: Thu, 29 Sep 2022 08:59:27 +0000
Message-ID: <193485.c1261981821@nixpkgs.nixlore.dev>
In-Reply-To: <193485@nixpkgs.nixlore.dev>
References: <193485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193485#issuecomment-1261981821
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test acme agda avahi proxy simple

@ofborg build nixosTests.acme nixosTests.agda nixosTests.avahi nixosTests.proxy nixosTests.simple tests.testers.nixosTest-example
