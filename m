From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: fix x86_64-darwin build
Date: Sat, 25 Mar 2023 17:42:04 +0000
Message-ID: <223094.r1357872508@nixpkgs.nixlore.dev>
In-Reply-To: <223094@nixpkgs.nixlore.dev>
References: <223094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223094#pullrequestreview-1357872508
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm happy to merge this so that the package is no longer broken.

However, I would like to understand why this change is require (sorry if it's obvious). I'm getting a code smell from the need remove `darwin.apple_sdk_11_0.callPackage`.

Reviewed-by: malob <malob@users.noreply.github.com>
