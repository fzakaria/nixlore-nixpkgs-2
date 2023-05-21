From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Sun, 21 May 2023 19:01:04 +0000
Message-ID: <232458.c1556261350@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1556261350
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I looked at this a bit and was able to patch the initial issue with this:

https://github.com/mcwitt/nixpkgs/commit/5198631f61310f49815ca650d609f8b87d5ce19c

With this, I'm able to launch the UI when using `cudaPackages.nsight_systems`. However, the UI still crashes when trying to load a profile as described in https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-1555095211. At least the behavior is now the same between `cudatoolkit` and `cudaPackages.nsight_systems`.
