From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] nss: 3.72 -> 3.73, fix CVE-2021-43527
Date: Thu, 02 Dec 2021 00:32:11 +0000
Message-ID: <148228.c984182652@nixpkgs.nixlore.dev>
In-Reply-To: <148228@nixpkgs.nixlore.dev>
References: <148228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148228#issuecomment-984182652
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's check a random nixos test here too to validate nss looks like it still works

@ofborg build nixosTests.opensmtpd
