From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3.epiphany frequently crashes in webprocess
Date: Wed, 23 Dec 2020 18:16:13 +0000
Message-ID: <98819.c750416782@nixpkgs.nixlore.dev>
In-Reply-To: <98819@nixpkgs.nixlore.dev>
References: <98819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98819#issuecomment-750416782
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just opened  #107486 which solves this issue for me. I've only tested with the `amdgpu` mesa driver, but it should theoretically solve the issue for all mesa drivers; it would be nice if someone with access to nvidia hardware could check whether this works with their proprietary drivers too.
