From: "alerque" <alerque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sile 0.14.7
Date: Mon, 26 Dec 2022 10:26:17 +0000
Message-ID: <206284.c1365066558@nixpkgs.nixlore.dev>
In-Reply-To: <206284@nixpkgs.nixlore.dev>
References: <206284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206284#issuecomment-1365066558
X-GitHub-Login: alerque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar The SHA you were asking about is 99fb246d724d.

The next upstream release will have [smarter logic](https://github.com/sile-typesetter/sile/pull/1669/files) for when to check for manual build tooling, which is not needed for the Nix build. This PR includes a workaround that supplies dummies for the checks and doesn't fail since they never actually get used.

Is there anything else holding up this PR? Should I rebase and/or squash all this or will the PR just be merged with a squash?
