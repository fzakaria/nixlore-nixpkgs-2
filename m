From: "virchau13" <virchau13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix tests on darwin
Date: Thu, 25 Aug 2022 10:10:04 +0000
Message-ID: <185634.c1227058078@nixpkgs.nixlore.dev>
In-Reply-To: <185634@nixpkgs.nixlore.dev>
References: <185634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185634#issuecomment-1227058078
X-GitHub-Login: virchau13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@voidcontext Huh, I didn't notice that. This didn't even solve #177074 either, Hydra still fails building kitty, even though it succeeds on my MacOS 10.14 system and risicle's 10.15 system. Is there a difference in the Nix sandbox between MacOS versions? What MacOS version is Hydra running?
