From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox "restart required"; "Sorry. We just need to do one small thing to keep going."
Date: Mon, 31 Aug 2020 10:49:50 +0000
Message-ID: <96708.c683706171@nixpkgs.nixlore.dev>
In-Reply-To: <96708@nixpkgs.nixlore.dev>
References: <96708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96708#issuecomment-683706171
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This suggests a crash occurs before a tab process can notify the browser about build IDs matching (restartrequired is a crash handler).

I cannot reproduce an issue myself. Could you provide an output of `nix-shell -p nix-info --run "nix-info -m"` command?
