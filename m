From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: with stdenv.lib; in meta -> with lib;
Date: Sun, 10 Jan 2021 21:43:36 +0000
Message-ID: <108978.c757548920@nixpkgs.nixlore.dev>
In-Reply-To: <108978@nixpkgs.nixlore.dev>
References: <108978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108978#issuecomment-757548920
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't you test it by generating all the drvs and making sure they're invariant? This should apply generally to refactorings that should not change semantics. I don't know if generating all drvs is hard or something but if yes, https://discourse.nixos.org/t/using-nixos-in-an-isolated-environment/3369 is probably relevant.
