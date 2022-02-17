From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/postgresql: correct manual
Date: Thu, 17 Feb 2022 20:06:09 +0000
Message-ID: <160380.c1043373199@nixpkgs.nixlore.dev>
In-Reply-To: <160380@nixpkgs.nixlore.dev>
References: <160380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160380#issuecomment-1043373199
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It won't upgrade during a nixos version upgrade. It only upgrades if you change `stateVersion`, which people shouldn't be doing anyways without knowing exactly what the impacts will be.
