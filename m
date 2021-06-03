From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_latest: 11 -> 12
Date: Thu, 03 Jun 2021 10:27:33 +0000
Message-ID: <116646.c853765319@nixpkgs.nixlore.dev>
In-Reply-To: <116646@nixpkgs.nixlore.dev>
References: <116646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116646#issuecomment-853765319
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 good catch, I wasn't even aware of that 2nd occurrence, thanks!
+1 for the deduplication, I've drafted an implementation in #125478 (it should be fine for Nixpkgs but could potentially cause issues with some overlays/patches - I guess it should be fine though and hopefully we'll soon have a `llvmPackages_git` for that (#120780)).
