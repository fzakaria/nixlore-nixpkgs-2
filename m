From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [22.05] Unbreak conan (upgrade pyjwt, conan)
Date: Mon, 27 Jun 2022 16:51:46 +0000
Message-ID: <178579.c1167603592@nixpkgs.nixlore.dev>
In-Reply-To: <178579@nixpkgs.nixlore.dev>
References: <178579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178579#issuecomment-1167603592
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I would rather see the conan bump in `release-22.05` to unbreak it, and then the pyjwt commits can target staging-22.05

Doesn't work because Conan requires pyjwt >= 2.4.0.
