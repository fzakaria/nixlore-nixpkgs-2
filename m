From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/test-driver: clean up threads correctly
Date: Sun, 24 Oct 2021 06:49:50 +0000
Message-ID: <142207.c950271105@nixpkgs.nixlore.dev>
In-Reply-To: <142207@nixpkgs.nixlore.dev>
References: <142207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142207#issuecomment-950271105
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

threads must be joined before exiting the application, so this change at best moved the issue further to the surface, but imo is correct.
