From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build `llvmPackages_10` on Darwin Catalina
Date: Mon, 01 Jun 2020 20:02:00 +0000
Message-ID: <89313.c637072640@nixpkgs.nixlore.dev>
In-Reply-To: <89313@nixpkgs.nixlore.dev>
References: <89313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89313#issuecomment-637072640
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Large rebuilds like go through staging first, which is merged back in batches. This can take a while since that usually takes some work to stabilise regressions. But the last merge happened recently so it will be included in the next batch.
