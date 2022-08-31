From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: remove ? null from inputs, remove with lib
Date: Wed, 31 Aug 2022 15:56:40 +0000
Message-ID: <183753.c1233125166@nixpkgs.nixlore.dev>
In-Reply-To: <183753@nixpkgs.nixlore.dev>
References: <183753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183753#issuecomment-1233125166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the reason for this change?

Reduce complexity and remove the error prone usage of ``package ? null`` in inputs.



> I think we should either fix `enableMinimal` so it produces a package useful for things besides systemd, or add back some other way of trimming the dependencies.

We probably only have this option because of dependency cycle(s). Another option would be to add an option like ``withPcsc``.
