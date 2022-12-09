From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Fri, 09 Dec 2022 13:46:56 +0000
Message-ID: <175649.r1211685603@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#pullrequestreview-1211685603
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`*ToPrependTo` was redundant.
`*Name` makes clear that we only need a name, not a variable reference, such as `$buildInputs`.
`...` is a possible meta-syntax for multiple arguments. (I think @fricklerhandwerk misunderstood this as a single argument with spaces)
