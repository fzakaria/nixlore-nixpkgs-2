From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Tue, 11 Oct 2022 11:42:20 +0000
Message-ID: <192086.c1274550833@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1274550833
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you mean the [dynamic loader](https://linux.die.net/man/8/ld-linux) that can be changed with `patchelf`, that would only work for dynamic executables.

Would anything prevent `patchelf` from *creating* the `.interp` section if it doesn't exist?
