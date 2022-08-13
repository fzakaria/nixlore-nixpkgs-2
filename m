From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: add nss to LD_LIBRARY_PATH
Date: Sat, 13 Aug 2022 19:02:41 +0000
Message-ID: <182069.c1214207516@nixpkgs.nixlore.dev>
In-Reply-To: <182069@nixpkgs.nixlore.dev>
References: <182069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182069#issuecomment-1214207516
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Discord wrapper adds its version of nss to LD_LIBRARY_PATH but the Firefox wrapper doesn't, so the Discord one wins and Firefox is unhappy.

Well, then discord is the problem. You would face the same issues ff you open other Firefox-derived browsers or applications depending on NSS for that matter. The solution is not to fix all apps depending on NSS. Can't we use patchelf for discord instead?
