From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terragrunt: removing terraform dependency
Date: Wed, 18 Nov 2020 17:58:11 +0000
Message-ID: <103670.c729854177@nixpkgs.nixlore.dev>
In-Reply-To: <103670@nixpkgs.nixlore.dev>
References: <103670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103670#issuecomment-729854177
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense. Terraform can be sourced from the path and it gives more flexibility to the user. 
Since each user has their own set of providers that they want to use, overriding terragrunt would also work but cause unnecessary rebuild.
