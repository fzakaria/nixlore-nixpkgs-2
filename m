From: "jasoncarr0" <jasoncarr0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: fix define-tag option
Date: Fri, 18 Jun 2021 18:34:12 +0000
Message-ID: <124799.c864210323@nixpkgs.nixlore.dev>
In-Reply-To: <124799@nixpkgs.nixlore.dev>
References: <124799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124799#issuecomment-864210323
X-GitHub-Login: jasoncarr0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this locally, and it fixed one major blocker for me upgrading to 21.05 (namely syntax errors related to the server block)

But I ran into another critical issue with forward-zones: https://github.com/NixOS/nixpkgs/issues/127386
