From: "onthestairs" <onthestairs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Tue, 23 Nov 2021 17:32:20 +0000
Message-ID: <140774.c976899227@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-976899227
X-GitHub-Login: onthestairs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `enableSeparateBinOutput = false;` (`bin` not `data`) worked for me, but I'm also quite unfamiliar with how things work so it was a bit of a guess.
