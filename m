From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mfcj5320dw{lpr,cupswrapper}: init at 3.0.1-1
Date: Tue, 25 Apr 2023 14:46:02 +0000
Message-ID: <141813.c1521920046@nixpkgs.nixlore.dev>
In-Reply-To: <141813@nixpkgs.nixlore.dev>
References: <141813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141813#issuecomment-1521920046
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl 

> The backup option is to wrap the driver with proot to bind /opt to the path in the nix store.

sorry to revive this old thread, but i'm in a similar situation. is there an example of using proot in nixpkgs? i imagine it would be similar to `wrapProgram`.
