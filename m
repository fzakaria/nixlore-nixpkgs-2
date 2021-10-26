From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqeal: master, add dependency
Date: Tue, 26 Oct 2021 08:59:27 +0000
Message-ID: <142858.c951729738@nixpkgs.nixlore.dev>
In-Reply-To: <142858@nixpkgs.nixlore.dev>
References: <142858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142858#issuecomment-951729738
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, instead of using `versionAtLeast ...`, use `lib.versions.isGt "1.0" o.version || o.version == "dev"` (assuming that the next version of CoqEAL will be at least 1.1 given the feature addition).

Yes, I just had the problem with it, and I did not have the patience to explain how to solve it. Sorry.
cf https://github.com/math-comp/math-comp/pull/817/files#diff-df12f6cc542a582b603c601e5ecc0a28dc39259b8484f153ee2f181800ebd389
