From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: 2.6.2.2 -> 2.6.3
Date: Thu, 09 Feb 2023 14:18:54 +0000
Message-ID: <213896.c1424262794@nixpkgs.nixlore.dev>
In-Reply-To: <213896@nixpkgs.nixlore.dev>
References: <213896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213896#issuecomment-1424262794
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, we need to be clear here.
Currently, the hackage snapshot in nixpkgs is so old, that Agda 2.6.3 does not exist. That is why this PR needs to wait for the next bump on haskell-updates.
But even then, Stackage LTS will be pinning our default version of Agda to 2.6.2.*.
Waiting until Agda reaches 2.6.3 all by itself will therefore probably still take months.
The purpose of this PR would be to jump that gun.
