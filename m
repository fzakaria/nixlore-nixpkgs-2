From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple `allowUnfreePredicate`s should compose with `or`
Date: Sun, 06 Apr 2025 16:42:46 +0000
Message-ID: <197325.c2781505893@nixpkgs.nixlore.dev>
In-Reply-To: <197325@nixpkgs.nixlore.dev>
References: <197325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197325#issuecomment-2781505893
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's hope that we can get some movement in this direction. [I have added a pull request that basically adds the proposed setting](https://github.com/NixOS/nixpkgs/pull/396595). However, I am not super satisfied with the option name as it should really be `nixpkgs.config.allowUnfreePackages`. But `nixpkgs.config` does not seem to be a module, which means I do don't know how to do that. :)
