From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ansible: split into ansible and ansible-base, update to 2.10.x
Date: Sun, 07 Mar 2021 16:13:26 +0000
Message-ID: <100147.c792303280@nixpkgs.nixlore.dev>
In-Reply-To: <100147@nixpkgs.nixlore.dev>
References: <100147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100147#issuecomment-792303280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The ansible package requires ansible-base.
> The ansible-base package holds the executables.

Create a boolean flag to include executables in ansible and include the ansible without them in ansible-base.
