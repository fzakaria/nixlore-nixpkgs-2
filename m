From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Byobu doesn't work
Date: Sat, 24 Jul 2021 18:49:37 +0000
Message-ID: <131353.c886096127@nixpkgs.nixlore.dev>
In-Reply-To: <131353@nixpkgs.nixlore.dev>
References: <131353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131353#issuecomment-886096127
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We'd need a NixOS module for that (`programs.byobu.enable = true`?), that creates `/etc/byobu/backend` and `/etc/byobu/socketdir`. This is what the Ubuntu package does.
