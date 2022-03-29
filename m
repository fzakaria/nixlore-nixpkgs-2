From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] python3.pkgs.twisted: 21.7.0 -> 22.2.0
Date: Tue, 29 Mar 2022 11:32:54 +0000
Message-ID: <165706.c1081756876@nixpkgs.nixlore.dev>
In-Reply-To: <165706@nixpkgs.nixlore.dev>
References: <165706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165706#issuecomment-1081756876
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should backport this. Major releases can cause trouble, maybe not necessarily for packages inside Nixpkgs but potentially for users outside Nixpkgs. While this solves a security issue, it is in my opinion more important to provide a stable set that causes no regressions. To resolve the security issue a patch might be made and applied instead.
