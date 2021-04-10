From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certbot: 1.13.0 -> 1.14.0
Date: Sat, 10 Apr 2021 10:48:37 +0000
Message-ID: <118965.c817116528@nixpkgs.nixlore.dev>
In-Reply-To: <118965@nixpkgs.nixlore.dev>
References: <118965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118965#issuecomment-817116528
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > We should be able to disable the whole package on darwin, since we did the same for home-assistant. I don't think the upstream really supports running it natively on darwin.
> 
> The wizard at certbot.eff.org lists macOS (and lists homebrew as an official install method, which also packages it.)

My bad, I thought about the nabucasa package (which is a dependency of home-assistant), but instead I came up with https://github.com/NixOS/nixpkgs/pull/119009. PTAL.
