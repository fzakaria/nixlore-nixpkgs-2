From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fido2: 0.9.3 -> 1.0.0
Date: Wed, 08 Jun 2022 21:24:11 +0000
Message-ID: <176916.c1150429465@nixpkgs.nixlore.dev>
In-Reply-To: <176916@nixpkgs.nixlore.dev>
References: <176916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176916#issuecomment-1150429465
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only aws-adfs remains. That package should be removed from `python3Packages` and should use `packageOverrides` to specify a version of fido2 that works.
cc @bhipple
