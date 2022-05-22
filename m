From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Session crashes at launch
Date: Sun, 22 May 2022 14:57:29 +0000
Message-ID: <174002.c1133913922@nixpkgs.nixlore.dev>
In-Reply-To: <174002@nixpkgs.nixlore.dev>
References: <174002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174002#issuecomment-1133913922
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pretty sure this is an upstream bug.
I had the same issue, I made it work again by deleting sessions `.config` folder (`~/.config/Session`).
This will log you out so make sure you have saved your recovery phrase first.

Let me know if it works.
