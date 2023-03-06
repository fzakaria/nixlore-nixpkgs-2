From: "xinyangli" <xinyangli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zellij stopped working
Date: Mon, 06 Mar 2023 01:50:57 +0000
Message-ID: <216961.c1455307715@nixpkgs.nixlore.dev>
In-Reply-To: <216961@nixpkgs.nixlore.dev>
References: <216961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216961#issuecomment-1455307715
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by removing `$HOME/.cache/zellij`, [according to this answer](https://github.com/zellij-org/zellij/issues/2170#issuecomment-1451883326).

@aktaboot
