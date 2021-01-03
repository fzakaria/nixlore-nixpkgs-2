From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 13:20:40 +0000
Message-ID: <108262.c753616186@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753616186
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it's confusing but we can create many `php` executables on NixOS. We specifically want you to run `/nix/store/6g0pahbisdd1jg26y5ixm3ywc04qrx4w-php-with-extensions-7.3.24/bin/php`, not `php` from a `nix-shell`. I believe if you run this `php` with a `-i` or even without arguments we'll have a better idea.

Thanks!
