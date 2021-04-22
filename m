From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: write tests that work despite differences in store path / can we bring some of home-manager's testing infra in nixpkgs ?
Date: Thu, 22 Apr 2021 00:03:51 +0000
Message-ID: <119474.c824441637@nixpkgs.nixlore.dev>
In-Reply-To: <119474@nixpkgs.nixlore.dev>
References: <119474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119474#issuecomment-824441637
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes thanks, I've already started playing with
```
   nmt = pkgs.fetchFromGitLab {
    owner = "rycee";
    repo = "nmt";
    rev = "d2cc8c1042b1c2511f68f40e2790a8c0e29eeb42";
    sha256 = "1ykcvyx82nhdq167kbnpgwkgjib8ii7c92y3427v986n2s5lsskc";
  };
```
