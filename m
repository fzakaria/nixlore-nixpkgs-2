From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Tue, 14 Dec 2021 07:06:15 +0000
Message-ID: <150548.c993221233@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#issuecomment-993221233
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> despite being some 500 lines of lua is indeed very much intended to be modified by the user

I think the intent of that is that you write your own scripts that you drop in `whatever.lua.d` and just call the same stuff upstream does, or, if you really need to override something, replace it with an empty file, systemd-style.
