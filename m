From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS always imports all modules
Date: Wed, 10 Jan 2024 23:36:49 +0000
Message-ID: <137168.c1885927082@nixpkgs.nixlore.dev>
In-Reply-To: <137168@nixpkgs.nixlore.dev>
References: <137168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137168#issuecomment-1885927082
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi @roberth :wave:

until this issue is resolved what is my best course of action? specify a [baseModules](https://github.com/NixOS/nixpkgs/blob/46ec6ef07f11ffa2ef8d95cb7c9faadd35b917c9/nixos/lib/eval-config.nix#L22) argument to [eval-config.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/eval-config.nix) which is a whittled down list of exactly what i need?
