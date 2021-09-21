From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modules/nix-daemon: Replace daemon(IO)NiceLevel options
Date: Tue, 21 Sep 2021 13:02:41 +0000
Message-ID: <138741.c923966299@nixpkgs.nixlore.dev>
In-Reply-To: <138741@nixpkgs.nixlore.dev>
References: <138741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138741#issuecomment-923966299
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps add a sentence like this to the options:

While a lower priority can improve system responsiveness during updates, it comes at the risk of slowing down or potentially starving crucial configuration updates, limiting your ability to fix problems during load.
