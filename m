From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Kernels 2021-08-18
Date: Wed, 18 Aug 2021 19:28:09 +0000
Message-ID: <134692.c901372570@nixpkgs.nixlore.dev>
In-Reply-To: <134692@nixpkgs.nixlore.dev>
References: <134692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134692#issuecomment-901372570
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understand that the hardened packages in Nixpkgs depend on the normal Linux packages, so they are almost always broken because hardened is almost always more than a week out of date. Now, in addition, the updater is broken as well.

There has been an informal policy to block all updates to normal Linux in order to prevent hardened from breaking, but I think that is really harmful.
