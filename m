From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] itch: open binary directly
Date: Thu, 02 Jun 2022 19:47:33 +0000
Message-ID: <173613.c1145277426@nixpkgs.nixlore.dev>
In-Reply-To: <173613@nixpkgs.nixlore.dev>
References: <173613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173613#issuecomment-1145277426
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say that this can now be reviewed.
Butler is added as a package. (Though, I didn't add any maintainer...)
The sandbox doesn't work. I didn't test if it did before.
One "regression" is that now the package is insecure because of `electron_11`. It was also there before, so it should have been insecure even then.
