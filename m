From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Foundationdb: package 7.1.26
Date: Thu, 30 Mar 2023 13:50:57 +0000
Message-ID: <215336.c1490342300@nixpkgs.nixlore.dev>
In-Reply-To: <215336@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336#issuecomment-1490342300
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To be honest, I don't know. I do know I was able to build on Nixbuild before rebasing, and now I'm running into strange issues that I'm troubleshooting with Rickard from their team. If it's not a big ask, it'd be nice to confirm it still works on latest master.

So I checked out your latest (602d1762c12) and `nix-build -A foundationdb71` just reused my cache, so I guess we can say it still works? :smile:
