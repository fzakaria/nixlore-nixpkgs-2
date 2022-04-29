From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.11] curl: backport security patches from 7.83.0
Date: Fri, 29 Apr 2022 17:56:36 +0000
Message-ID: <170659.c1113578684@nixpkgs.nixlore.dev>
In-Reply-To: <170659@nixpkgs.nixlore.dev>
References: <170659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170659#issuecomment-1113578684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Is this documented anywhere? (I'm trying to learn how things work and am happy to read anything)

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#criteria-for-backporting-changes

In general, we want to avoid causing potential regressions.

> 2\. What is the difference between a `staging-21.11` branch and the `staging` branch? The PR I linked was pointing to the `staging` branch.

`staging` is for the unstable channels, `staging-YY.MM` is for a release channel.

https://nixos.org/manual/nixpkgs/stable/#idm140737315152640
