From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-doc: 0.5.3->0.5.4 to support nix 2.9.0
Date: Tue, 31 May 2022 16:04:43 +0000
Message-ID: <175567.c1142326997@nixpkgs.nixlore.dev>
In-Reply-To: <175567@nixpkgs.nixlore.dev>
References: <175567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175567#issuecomment-1142326997
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, ok. Then this PR is good to merge. 

I briefly used Naersk inside my project but I think it regressed on build time or something, so I reverted it to basic buildRustPackage which works nicely.
