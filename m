From: "hitsmaxft" <hitsmaxft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pico-sdk is missing tinyusb submodule
Date: Mon, 01 Jan 2024 02:21:19 +0000
Message-ID: <175297.c1873110324@nixpkgs.nixlore.dev>
In-Reply-To: <175297@nixpkgs.nixlore.dev>
References: <175297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175297#issuecomment-1873110324
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the latest pico-idk 1.5.1 has  tinyusb  as submodule, and tinyusb have lots of submodules, that's the cause of huge file size if  fetchgit with fetchSubmodule=true (there's not an option to disable recursive fetching)
