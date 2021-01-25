From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fold -> foldr
Date: Mon, 25 Jan 2021 13:51:45 +0000
Message-ID: <110742.r575413913@nixpkgs.nixlore.dev>
In-Reply-To: <110742@nixpkgs.nixlore.dev>
References: <110742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110742#pullrequestreview-575413913
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Next up, somebody should go through uses of `foldr` to check whether we can gain memory or speed savings by using `foldl'` instead.

Reviewed-by: Profpatsch <Profpatsch@users.noreply.github.com>
