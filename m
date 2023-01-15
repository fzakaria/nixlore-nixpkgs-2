From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nagelfar: init at 1.3.3
Date: Sun, 15 Jan 2023 14:07:26 +0000
Message-ID: <199106.c1383159962@nixpkgs.nixlore.dev>
In-Reply-To: <199106@nixpkgs.nixlore.dev>
References: <199106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199106#issuecomment-1383159962
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NobbZ Conflict fixed. I build Nagelfar using $ `nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'` and it works fine. Is there something I am missing here?
