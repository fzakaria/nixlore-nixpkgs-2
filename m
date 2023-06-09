From: "sbellem" <sbellem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx_psw,sgx_sdk: 2.16 -> 2.17
Date: Fri, 09 Jun 2023 20:02:15 +0000
Message-ID: <181083.c1585069251@nixpkgs.nixlore.dev>
In-Reply-To: <181083@nixpkgs.nixlore.dev>
References: <181083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181083#issuecomment-1585069251
X-GitHub-Login: sbellem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @rvolosatovs I'm sorry, I do not wish to overstep on your work, but the latest release is now v2.19 and I was curious as to what it would take to perform the upgrade, and I ended up opening pull request https://github.com/NixOS/nixpkgs/pull/236815 to upgrade `sgx-sdk` and `sgx-psw` to v2.19.

I'm fine to combine our work if you wish. Besides changing the version numbers and hashes, upgrading to v2.19 (or v2.18) requires some small changes as there's a new dependency that needs to be symlinked.
