From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djenrandom: init at 1.0
Date: Thu, 24 Aug 2023 13:59:56 +0000
Message-ID: <245757.c1691740323@nixpkgs.nixlore.dev>
In-Reply-To: <245757@nixpkgs.nixlore.dev>
References: <245757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245757#issuecomment-1691740323
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit (24.August): Also the compilation on x86-darwin did have some problems. Now `platforms` does state `x86_64-linux`.

Instead of setting it to `x86_64-linux` you should set it back to  `lib.platforms.x86` and mark darwin as a bad platform: https://nixos.org/manual/nixpkgs/stable/#var-meta-badPlatforms
