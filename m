From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages: removes Python2 broken packages
Date: Fri, 22 Oct 2021 14:02:49 +0000
Message-ID: <141794.c949661329@nixpkgs.nixlore.dev>
In-Reply-To: <141794@nixpkgs.nixlore.dev>
References: <141794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141794#issuecomment-949661329
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any package being removed or renamed needs an alias: https://nixos.org/manual/nixpkgs/stable/#steps-to-remove-a-package-from-nixpkgs

I don't think it makes sense in this case because packages were already broken and this is clean-up. This PR is even removing some aliases. The goal is to lower the noise. Packages that have hope of being saved were marked as being broken. I'm not adding 114 aliases (for no good reason).
