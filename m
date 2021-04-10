From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.14.0 -> 1.15.1
Date: Sat, 10 Apr 2021 20:23:40 +0000
Message-ID: <118647.c817197594@nixpkgs.nixlore.dev>
In-Reply-To: <118647@nixpkgs.nixlore.dev>
References: <118647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118647#issuecomment-817197594
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also since this is golang I'm guessing this negative length will merely result in a panic, and thus be a DoS (despite github scoring it `7.5 HIGH`).
