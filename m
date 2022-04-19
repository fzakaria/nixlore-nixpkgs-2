From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: Pass-through CLI args
Date: Tue, 19 Apr 2022 14:12:40 +0000
Message-ID: <162738.c1102707535@nixpkgs.nixlore.dev>
In-Reply-To: <162738@nixpkgs.nixlore.dev>
References: <162738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162738#issuecomment-1102707535
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bleb, a larger problem: something in the openjdk8 8u272-b10 -> 8u322-ga update that is in nixpkgs-unstable broke Starsector. Officially it only supports JRE7, to begin with, but it definitely works fine with older JRE8 versions.
