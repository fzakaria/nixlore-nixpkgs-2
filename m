From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Tue, 03 May 2022 15:45:20 +0000
Message-ID: <171354.c1116250279@nixpkgs.nixlore.dev>
In-Reply-To: <171354@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#issuecomment-1116250279
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gador I guess I should have called the PR "random Python stuff". I just started with trytond and then saw that passlib doesn't specify extras-require even though trytond depends on passlib[bcrypt] and passlib[argon2] so I went ahead and changed that.
