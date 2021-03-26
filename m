From: "crazazy" <crazazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild: Added a version check
Date: Fri, 26 Mar 2021 17:58:15 +0000
Message-ID: <117707.c808413189@nixpkgs.nixlore.dev>
In-Reply-To: <117707@nixpkgs.nixlore.dev>
References: <117707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117707#issuecomment-808413189
X-GitHub-Login: crazazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is gonna cause a problem for nix 2.12.1-3 thinking

As far as I am aware, after this we should be moving to 3.0
thought I might want to add another dot to the regex so that we dont accidentally check for a minor+hotfix combination yeah...
