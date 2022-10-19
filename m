From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.1.11 -> 1.2.0
Date: Wed, 19 Oct 2022 14:30:07 +0000
Message-ID: <196763.c1284111580@nixpkgs.nixlore.dev>
In-Reply-To: <196763@nixpkgs.nixlore.dev>
References: <196763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196763#issuecomment-1284111580
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing the update, I noticed that vkQuake is broken on Darwin. On x86_64-darwin, it just renders a texture atlas in the top level corner. On aarch64-darwin, it crashes. It appears the breakage happened with #184123. If I back to 1.13 and SDL2 to a 2.0.x release (because vkQuake 1.13 checks and bails if the SDL2 is newer), it works. @ylh
