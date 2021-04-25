From: "seb314" <seb314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-commander: init at unstable-2021-04-18
Date: Sun, 25 Apr 2021 20:59:01 +0000
Message-ID: <119895.c826388941@nixpkgs.nixlore.dev>
In-Reply-To: <119895@nixpkgs.nixlore.dev>
References: <119895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119895#issuecomment-826388941
X-GitHub-Login: seb314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the review! In addition to applying most of your suggestions (see comments), I did some changes that I hope will be more correct regarding runtime dependencies (it seems that while the original commit worked fine from nix-shell, it resulted in an import error when I tried using matrix commander as a dependency from another nix-packaged app (jvm-based). The new version works locally from nix shell (as before) and avoids the import error when called from the other program. Hovewer, when called from my other app, actuall sending still doesn't work -- but that might be a problem on the other program/package's side...
