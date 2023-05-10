From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.aiohttp` build failure on x86_64-linux as of `852f4bea`
Date: Wed, 10 May 2023 13:22:20 +0000
Message-ID: <230597.c1542204681@nixpkgs.nixlore.dev>
In-Reply-To: <230597@nixpkgs.nixlore.dev>
References: <230597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230597#issuecomment-1542204681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pytest-xdist was removed before in af84578114a3ae3cea9297e58bf4b26cb869a39d and I didn't search the history when doing the change. Lets remove it again and add a comment to not add it back.
