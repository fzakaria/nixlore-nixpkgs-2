From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bugfix/bitcoind-enable
Date: Tue, 10 Oct 2023 15:18:27 +0000
Message-ID: <259765.c1755673488@nixpkgs.nixlore.dev>
In-Reply-To: <259765@nixpkgs.nixlore.dev>
References: <259765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259765#issuecomment-1755673488
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it makes sense to fix this. The fix looks good. 

There's a slight chance that it might break some users configs, which are using a `bitcoind` service but don't have `enable` set to `true`.
