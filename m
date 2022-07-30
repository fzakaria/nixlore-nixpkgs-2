From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gum: init at 0.1.0
Date: Sat, 30 Jul 2022 03:30:52 +0000
Message-ID: <183396.c1200078617@nixpkgs.nixlore.dev>
In-Reply-To: <183396@nixpkgs.nixlore.dev>
References: <183396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183396#issuecomment-1200078617
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well Go 1.17's build is failing, so...

I suggest you narrow down your overlay usage to see what could possibly be going wrong here, since there's definitely something that isn't right as evidenced by the Go 1.17 build being different than it should be on the Nixpkgs revision you use.

Also, we should probably stop discussing this here to avoid emailing so many people. Feel free to pop by the Matrix channel and find me, we can talk more there if you'd like.
