From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Mon, 22 Feb 2021 15:25:39 +0000
Message-ID: <113976.c783453418@nixpkgs.nixlore.dev>
In-Reply-To: <113976@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#issuecomment-783453418
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the Chromium output, could you explain how you would install it into an Ungoogled Chromium profile?

For the Firefox output, it doesn't drop into the `programs.firefox.extensions` option of [home-manager](https://github.com/nix-community/home-manager). It seems like the .xpi needs to be in a specific subdirectory for it to work. You don't necessarily have to support that if that's not your goal though.
