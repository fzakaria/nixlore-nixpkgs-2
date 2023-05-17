From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: manual-config: use a non-random path for $buildRoot
Date: Wed, 17 May 2023 23:20:19 +0000
Message-ID: <232508.c1552205482@nixpkgs.nixlore.dev>
In-Reply-To: <232508@nixpkgs.nixlore.dev>
References: <232508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232508#issuecomment-1552205482
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Testing this right now, will know in 15-20min when the two kernel builds are done.

Tried it, didn't work, might have done something wrong but I think keeping the build dir deterministic is probably for the best anyway. So I suggest we go with this PR as is.
