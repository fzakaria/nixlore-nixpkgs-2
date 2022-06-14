From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv: 2.6.6 -> 3.0.1
Date: Tue, 14 Jun 2022 06:01:01 +0000
Message-ID: <177222.c1154750877@nixpkgs.nixlore.dev>
In-Reply-To: <177222@nixpkgs.nixlore.dev>
References: <177222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177222#issuecomment-1154750877
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

huh, it does appear that all clients need sdl for sound, will fix.
(there is also in theory a naked alsa sound plugin, but I guess why bother.  I verified that the sdl one works)
