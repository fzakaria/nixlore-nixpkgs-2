From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sat, 08 Aug 2020 14:18:12 +0000
Message-ID: <94891.c670934282@nixpkgs.nixlore.dev>
In-Reply-To: <94891@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#issuecomment-670934282
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cdepillabout , I'll have some time tomorrow to look into it.

> In general you will want to look for how to package stuff here in nixpkgs, not in the upstream repos.

FWIW I'm not packing it per-se but I'm taking advantages of Cachix and Github Actions. Isn't there something like `fetchTarball` but that can ignore the `default.nix` files so it avoids IFD? That seems like a rather common scenario. 

Also, the current `default.nix` in this PR builds fine locally by running `nix-build -A dconf2nix`. Is there a way to verify there is no IFD happening? So I can test it locally.

Thanks again for your time!
