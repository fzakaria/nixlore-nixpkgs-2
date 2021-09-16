From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove isMachO helper function
Date: Thu, 16 Sep 2021 22:35:20 +0000
Message-ID: <138186.c921304614@nixpkgs.nixlore.dev>
In-Reply-To: <138186@nixpkgs.nixlore.dev>
References: <138186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138186#issuecomment-921304614
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple thoughts:

* This should, unfortunately, probably go into staging
* We should add a test that a trivial `nix develop` works so that this doesn't happen again

We may want to consider merging straight to master instead of staging since there is no risk of breakage (the function is not used anywhere)
