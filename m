From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nsncd: 23.05 regression compared to 22.11
Date: Wed, 01 Mar 2023 09:56:02 +0000
Message-ID: <218813.c1449741620@nixpkgs.nixlore.dev>
In-Reply-To: <218813@nixpkgs.nixlore.dev>
References: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813#issuecomment-1449741620
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sir4ur0n hmmh, we do have a `nixos/tests/sudo.nix` which does succeed, and we also have `nixos/tests/google-oslogin/default.nix` which does succeed, testing ssh over sudo.

What is the user you ssh in as? Is oslogin enabled, or how does it work?
