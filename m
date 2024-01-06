From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.extendMkDerivation: init
Date: Sat, 06 Jan 2024 10:15:11 +0000
Message-ID: <234651.c1879627226@nixpkgs.nixlore.dev>
In-Reply-To: <234651@nixpkgs.nixlore.dev>
References: <234651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-1879627226
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we place the definitions of build helpers under `pkgs/by-name` (e. g. `pkgs/by-name/fe/fetchFromGitHub/package.nix`)?

Unsure.  I find `pkgs/build-support` useful (to find what top-level build helpers exist) and `package.nix` doesn't make much sense to me for build helpers.
