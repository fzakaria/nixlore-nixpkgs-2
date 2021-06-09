From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python3Packages.azure*: bump
Date: Wed, 09 Jun 2021 23:01:14 +0000
Message-ID: <126405.c858155834@nixpkgs.nixlore.dev>
In-Reply-To: <126405@nixpkgs.nixlore.dev>
References: <126405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126405#issuecomment-858155834
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit adding PyGithub is after the commit that uses it. If you don't want to reorder the commits into an order where everything builds, maybe squash so we don't break bisection?

pygithub wasn't used in azure-cli 2.23, so it should be harmless
