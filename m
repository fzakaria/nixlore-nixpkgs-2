From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Wed, 03 Mar 2021 07:50:13 +0000
Message-ID: <110742.c789514353@nixpkgs.nixlore.dev>
In-Reply-To: <110742@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#issuecomment-789514353
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Next up, somebody should go through uses of `foldr` to check whether we can gain memory or speed savings by using `foldl'` instead.

perhaps should be done in a separate PR as suggested by @Profpatsch
