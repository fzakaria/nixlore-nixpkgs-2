From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Wed, 14 Apr 2021 21:12:14 +0000
Message-ID: <119456.c819836080@nixpkgs.nixlore.dev>
In-Reply-To: <119456@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#issuecomment-819836080
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you need a nix-shell with a new software version please start do nested nix-shells instead of relying on timeouts which can cause fork bombs on slow machines.
