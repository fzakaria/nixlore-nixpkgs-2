From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: handle watch-dir
Date: Sun, 16 Aug 2020 09:39:16 +0000
Message-ID: <95522.c674504704@nixpkgs.nixlore.dev>
In-Reply-To: <95522@nixpkgs.nixlore.dev>
References: <95522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95522#issuecomment-674504704
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Great :) I still can't test it, but it looks like there is a missing `''}` in the AppArmor profile there: https://github.com/NixOS/nixpkgs/commit/42dd740ffe0230a91ad22f39932d497b6d9f1764#diff-3b9521332ddaab17070757e70eb2ff9bR421
