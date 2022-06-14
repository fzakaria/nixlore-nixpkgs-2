From: "adsr" <adsr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mle: 1.4.3 -> 1.5.0
Date: Tue, 14 Jun 2022 21:48:01 +0000
Message-ID: <175327.c1155743453@nixpkgs.nixlore.dev>
In-Reply-To: <175327@nixpkgs.nixlore.dev>
References: <175327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175327#issuecomment-1155743453
X-GitHub-Login: adsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @sikmir. Latest commit works on a fastmac instance (switched from `poll` to `select`). Filed https://github.com/termbox/termbox2/issues/31 to investigate.
