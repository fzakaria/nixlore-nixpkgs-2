From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: prevent propagating inputs and polluting user's PYTHONPATH
Date: Thu, 01 Jun 2023 11:31:46 +0000
Message-ID: <235123.c1571878585@nixpkgs.nixlore.dev>
In-Reply-To: <235123@nixpkgs.nixlore.dev>
References: <235123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235123#issuecomment-1571878585
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a problem with the python hooks. In `mkShell`, `packages` is `nativeBuildInputs`, so that part should be fine afaict.
Adding `strictDeps = true` doesn't help.

@FRidh what do you think?
