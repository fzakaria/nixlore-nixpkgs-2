From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: BiglyBT, Vuze continuation
Date: Sun, 03 Mar 2024 18:04:42 +0000
Message-ID: <124253.c1975247153@nixpkgs.nixlore.dev>
In-Reply-To: <124253@nixpkgs.nixlore.dev>
References: <124253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124253#issuecomment-1975247153
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've worked on it a little, got working package. There might be problems with autoupdate - shared plugins cannot self-update as they're builded into package. Auto-updating can be disabled in settings, which are saved per user in `~/.biglybt`
