From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Terraform 0.13 providers update strategy
Date: Sat, 26 Sep 2020 11:39:24 +0000
Message-ID: <98652.c699484032@nixpkgs.nixlore.dev>
In-Reply-To: <98652@nixpkgs.nixlore.dev>
References: <98652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98652#issuecomment-699484032
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's a big refactor, I think it's okay to drop non-standard providers. Those can be re-added later by extending the set of providers using purely nix code.
