From: "jocelynthode" <jocelynthode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readarr: init at 0.1.4.1596
Date: Mon, 28 Nov 2022 18:32:46 +0000
Message-ID: <203487.c1329558152@nixpkgs.nixlore.dev>
In-Reply-To: <203487@nixpkgs.nixlore.dev>
References: <203487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203487#issuecomment-1329558152
X-GitHub-Login: jocelynthode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package should build for `aarch64-linux` and `x86_64-darwin` but I cannot test these. I was able to build the application and run it `nix-build -A readarr ./` and `./result/bin/Readarr`

As I never added a module I'm not sure how to test it given that I'm using flakes in my configuration and I only found ways to test it when not using flakes. If someone can explain how to test it when using flakes, I can test it as well.
