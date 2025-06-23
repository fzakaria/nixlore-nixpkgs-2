From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Tube archivist
Date: Mon, 23 Jun 2025 10:55:13 +0000
Message-ID: <248397.c2995954001@nixpkgs.nixlore.dev>
In-Reply-To: <248397@nixpkgs.nixlore.dev>
References: <248397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248397#issuecomment-2995954001
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the config above uses native nixos redis rather than a redis container with redisjson.
The upstream project shows some concerns with Elastic Search version mismatches but it's a lot easier not needing redisjson.
