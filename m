From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/PULL_REQUEST_TEMPLATE.md: add extra referfence to pkgs/README.md
Date: Thu, 14 Sep 2023 00:38:19 +0000
Message-ID: <255026.c1718489111@nixpkgs.nixlore.dev>
In-Reply-To: <255026@nixpkgs.nixlore.dev>
References: <255026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255026#issuecomment-1718489111
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because, ehr, this PR does not require software compilation or installation...

Even for that a lot of points don't apply! Nixpkgs is just so varied. I think the PR template might work better something like this:

> - [ ] The change is tested [link to document showing how to test different parts]
> - [ ] The change is documented (if necessary) [link to document explaining what changes need to be documented and how]

Where the linked documents go to into the specifics. That's for a future PR though.

> A link into CONTRIBUTING.md? LGTM

This is already the case fwiw, the [overview section](https://github.com/NixOS/nixpkgs/blob/9ef8374074b8a00f01547a09cd8bac4d0519e5d9/CONTRIBUTING.md#overview) links to `pkgs/README.md`, and its [overview section](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#overview) links to `pkgs/by-name/README.md`.

Oh and also I don't think it should be necessary because `pkgs/by-name` will become enforced (when applicable) in the future, and for now it's still in the early stages.
