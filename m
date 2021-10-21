From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Thu, 21 Oct 2021 01:12:56 +0000
Message-ID: <141229.c948159906@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-948159906
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like your proposal, but for building/marking as broken I propose an alternative: introducing package maintainers to the rPackages tree. Merge criteria can then be as simple as all maintained packages are either building or marked as broken. Marking as broken could be done with a grace period of 7 days after notifying the maintainer to allow for regular merges.
