From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Sat, 03 Apr 2021 09:37:46 +0000
Message-ID: <116074.c812841094@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-812841094
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NinjaTrappeur Yeah, it seems to have surprisingly few dependents, many of which are already broken or abandoned. I did try building all of them and the build status was unchanged for all packages. `plv8` even has its own version of `v8` already, so it shouldn't be affected.
