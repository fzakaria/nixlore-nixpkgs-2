From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-rp2040: init at version 0.12.0
Date: Tue, 18 Jul 2023 08:36:06 +0000
Message-ID: <179713.c1639767926@nixpkgs.nixlore.dev>
In-Reply-To: <179713@nixpkgs.nixlore.dev>
References: <179713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179713#issuecomment-1639767926
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry that I didn't respond :see_no_evil:

> Do I have to clean something such that the build starts from a clean slate?

Usually not maybe you ran into some borged state, cleaning your local cache might help. You could do that with `nix-collect-garbage --delete-old`

> Apparently the git hash has changed again. How can this happen, if the revision stays the same? I'm very confused. I'm now at
sha256-VtaqIgf63t7/o8KSxqYUgPcwj0crxQSTOCbmepx+vPw=

people force pushing some stuff.

> After removing leaveDotGit the build nix-build -A openocd-rp2040 failed and I wanted to put it back in. But now the build still fails with the same error as without the leaveDotGit

that doesn't happen to me, it works fine locally without leaveDotGit.
