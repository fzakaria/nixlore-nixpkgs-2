From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: phpPackages.composer does not pick up php.withExtensions
Date: Sun, 08 Aug 2021 16:13:23 +0000
Message-ID: <132972.c894820037@nixpkgs.nixlore.dev>
In-Reply-To: <132972@nixpkgs.nixlore.dev>
References: <132972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132972#issuecomment-894820037
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example?

This is what I do:
```
php' = pkgs.php.withExtensions ...
composer' = php'.packages.composer;
```

Are you doing this in a `nix-shell`?
