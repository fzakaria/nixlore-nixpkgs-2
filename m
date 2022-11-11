From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.gitlab: 3.18.0 -> 3.19.0
Date: Fri, 11 Nov 2022 05:53:17 +0000
Message-ID: <200642.c1311260770@nixpkgs.nixlore.dev>
In-Reply-To: <200642@nixpkgs.nixlore.dev>
References: <200642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200642#issuecomment-1311260770
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/gitlabhq/terraform-provider-gitlab/releases/tag/v3.19.0
> This release hosted on GitHub only exists because it is the only way to publish to the Terraform Provider Registry.

As binaries still need to be hosted on github we probably won't see many providers that don't have their source on github, probably isn't worth the overhead of adding support for non-github source, easier to point people to https://github.com/nix-community/nixpkgs-terraform-providers-bin.
