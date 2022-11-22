From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starsector: fix jvm compatibility, startup crashes and sound, add passthru.updateScript
Date: Tue, 22 Nov 2022 14:14:23 +0000
Message-ID: <181422.c1323745013@nixpkgs.nixlore.dev>
In-Reply-To: <181422@nixpkgs.nixlore.dev>
References: <181422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181422#issuecomment-1323745013
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see, the jars don't show up in /run/current-system/sw, but I haven't checked with nix-env/.nix-profile. I don't use nix-env on my systems, but it looks like that change from the other PR is pretty straightforward if someone who does is bothered by it.
