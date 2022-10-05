From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default golang to 1.19
Date: Wed, 05 Oct 2022 06:10:11 +0000
Message-ID: <192333.c1267986274@nixpkgs.nixlore.dev>
In-Reply-To: <192333@nixpkgs.nixlore.dev>
References: <192333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192333#issuecomment-1267986274
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would we accept a PR that pins every existing user of `buildGoModule` to `buildGo118Module` and switching the default to `buildGo119Module` on master. This would change the default for new modules and allow piecemeal work on migrating  all existing modules.

I'm not against a single effort like https://github.com/NixOS/nixpkgs/pull/179622, but I don't think I could set aside the time to manage something like that, and I'm interested in helping out.
