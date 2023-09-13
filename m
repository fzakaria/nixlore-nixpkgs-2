From: "nullie" <nullie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vagrant: 2.3.4 -> 2.3.7, vagrant-libvirt-provider: 0.8.2 -> 0.12.2
Date: Wed, 13 Sep 2023 12:48:12 +0000
Message-ID: <240996.c1717565139@nixpkgs.nixlore.dev>
In-Reply-To: <240996@nixpkgs.nixlore.dev>
References: <240996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240996#issuecomment-1717565139
X-GitHub-Login: nullie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure 

    overlay-updates = final: prev: {
      # Vagrant 2.3.7
      vagrant =
        (import (prev.fetchFromGitHub {
          owner = "teutat3s";
          repo = "nixpkgs";
          rev = "ve889ab5";
          hash = "sha256-6bIhM+ZtAyp1omKACtKIXXJecE/SAPVL4Demp1mb15w=";
        }) {inherit system;})
        .vagrant;
    };
