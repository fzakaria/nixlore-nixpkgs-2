From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord's disable breaking updates script breaks if settings.json is invalid
Date: Tue, 03 Jan 2023 17:19:54 +0000
Message-ID: <206106.c1370030514@nixpkgs.nixlore.dev>
In-Reply-To: <206106@nixpkgs.nixlore.dev>
References: <206106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206106#issuecomment-1370030514
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this same issue and adding an `~/.config/discord/settings.json` with contents `{}` got it running for me as well.
