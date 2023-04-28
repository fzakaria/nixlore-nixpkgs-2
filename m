From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symfony-cli prefers host's PHP binaries over binaries installed by Nix
Date: Fri, 28 Apr 2023 19:58:30 +0000
Message-ID: <228735.c1528024824@nixpkgs.nixlore.dev>
In-Reply-To: <228735@nixpkgs.nixlore.dev>
References: <228735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228735#issuecomment-1528024824
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree after making a couple of tests, I believe that wrapping the binary with the PHP path is not necessary... Check the screenshot in https://github.com/NixOS/nixpkgs/pull/228766#issuecomment-1528021458
