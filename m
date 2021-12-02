From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/google-compute-config: fix module
Date: Thu, 02 Dec 2021 07:47:36 +0000
Message-ID: <144761.c984371123@nixpkgs.nixlore.dev>
In-Reply-To: <144761@nixpkgs.nixlore.dev>
References: <144761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144761#issuecomment-984371123
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should we downgrade the package for now?

We have two options for a quick fix:

1. Downgrade `google-compute-guest-configs`. Pro: easy, Con: the downgrade could backfire and break some downstream deployments. Ping @cpcloud since you bumped that one.
2. Merge this PR as is. Pro: fixes the module, Con: procrastination being procrastination, the patch may end up never be sent upstream.

I'm unlikely to have the required bandwidth to properly push the patch upstream for the next 2 months.
