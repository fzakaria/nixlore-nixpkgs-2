From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: terraform-0.13.2: 1 advisory [9.8]
Date: Tue, 06 Oct 2020 16:58:44 +0000
Message-ID: <99858.c704414467@nixpkgs.nixlore.dev>
In-Reply-To: <99858@nixpkgs.nixlore.dev>
References: <99858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99858#issuecomment-704414467
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually `pkgs.terraform-providers.aws` that is vulnerable. Our update script is a pain so I don't feel particularly inclined to fix this. It will get better once https://github.com/NixOS/nixpkgs/pull/99198 has been merged.
