From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: deunify clang/gcc treatment of -isystem
Date: Sat, 08 Apr 2023 19:39:11 +0000
Message-ID: <225220.c1500963383@nixpkgs.nixlore.dev>
In-Reply-To: <225220@nixpkgs.nixlore.dev>
References: <225220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225220#issuecomment-1500963383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have cherry-picked 4b9280f8fd008b7bd22aeff50ede5195dcf355fb and then reverted it so we won't forget to do so.

Once `staging-next` merges to `staging` github will drop the cherry-picked commit, and then when this merges it will revert 4b9280f8fd008b7bd22aeff50ede5195dcf355fb.
