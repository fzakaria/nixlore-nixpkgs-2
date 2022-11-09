From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redis: misc module changes
Date: Wed, 09 Nov 2022 20:51:05 +0000
Message-ID: <200319.c1309360111@nixpkgs.nixlore.dev>
In-Reply-To: <200319@nixpkgs.nixlore.dev>
References: <200319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200319#issuecomment-1309360111
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've never used anything in Redis needing it to rewrite its config file

My understanding is that a user/client can just issue `CONFIG SET` and `CONFIG REWRITE` commands, as long as they have sufficient permissions. However, I assume barely any application does that.
