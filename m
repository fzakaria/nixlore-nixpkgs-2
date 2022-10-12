From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 12 Oct 2022 06:00:25 +0000
Message-ID: <184511.c1275632485@nixpkgs.nixlore.dev>
In-Reply-To: <184511@nixpkgs.nixlore.dev>
References: <184511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184511#issuecomment-1275632485
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@milahu Isn't what you're doing basically the same as `nix build .#python39.pkgs.playwright.browsers -o ~/.cache/ms-playwright`, or am I missing something here (assuming `.` is this PR)?
