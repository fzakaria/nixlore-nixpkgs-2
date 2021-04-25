From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: clicking links does not open them in browser
Date: Sun, 25 Apr 2021 17:18:37 +0000
Message-ID: <108995.c826358042@nixpkgs.nixlore.dev>
In-Reply-To: <108995@nixpkgs.nixlore.dev>
References: <108995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108995#issuecomment-826358042
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, `(discord.override { nss = nss_latest; })` did the trick; will move discussion there, thanks!
