From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 100.0.4896.88 -> 100.0.4896.127
Date: Sat, 16 Apr 2022 22:09:39 +0000
Message-ID: <168794.c1100762419@nixpkgs.nixlore.dev>
In-Reply-To: <168794@nixpkgs.nixlore.dev>
References: <168794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168794#issuecomment-1100762419
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please use the update script next time. The `chromiumBeta` update was already in the `master` branch (#168717) but 100.0.4896.127 wasn't yet available when I ran the script (Google's CI job for releasing the tarball is pretty slow sometimes...).

With all due respect I did use the update script and it did touch beta and dev. I should have spotted that and left it out of the commit.

Do you invoke the script thru the `maintainers/update.nix` thing?
