From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux.stdenv: revert gcc11 update for x86_64-linux
Date: Mon, 27 Jun 2022 12:48:33 +0000
Message-ID: <175319.c1167311152@nixpkgs.nixlore.dev>
In-Reply-To: <175319@nixpkgs.nixlore.dev>
References: <175319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175319#issuecomment-1167311152
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there are specific program which only work with gcc10 we can always build them with gcc10 but reverting the default because of a small amount of none essential programs break is not how we can keep things up to date.
