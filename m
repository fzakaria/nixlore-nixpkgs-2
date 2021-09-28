From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.77.0
Date: Tue, 28 Sep 2021 20:39:41 +0000
Message-ID: <124502.c929608053@nixpkgs.nixlore.dev>
In-Reply-To: <124502@nixpkgs.nixlore.dev>
References: <124502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124502#issuecomment-929608053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something needs to be done about this update.
Some options I see right now (partly copying what vcunat already wrote above):
- drop the commit that is causing issues on darwin
- use an older curl version for darwin (bootstraping)

Blocking this important update for more than 3 months just because Darwin stdenv is way behind and not easy to maintain is a pity but it shouldn't hold back Linux and create a lot of extra work for all people maintaining the Linux part of nixpkgs and NixOS.
