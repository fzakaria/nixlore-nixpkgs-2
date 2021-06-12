From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove empty go vendor deps
Date: Sat, 12 Jun 2021 18:05:27 +0000
Message-ID: <126682.c860088624@nixpkgs.nixlore.dev>
In-Reply-To: <126682@nixpkgs.nixlore.dev>
References: <126682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126682#issuecomment-860088624
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An empty vendor derivation doesn't seem to be a real problem. By turning it into an error, we are creating a potential problem.
Perhaps the vendor directory fetcher could suggest setting `null` here instead of setting a hash.
Or perhaps this corner case should be noted somewhere in a comment.

Whether we merge or close this pr is rather inconsequential.

If this little discovery doesn't lead to any relevant insights for the go maintainers, that's also ok and they can ignore this.
