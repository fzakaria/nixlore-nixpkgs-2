From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge ungoogled-chromium back into the chromium expressions
Date: Fri, 18 Dec 2020 18:14:42 +0000
Message-ID: <106475.c748239815@nixpkgs.nixlore.dev>
In-Reply-To: <106475@nixpkgs.nixlore.dev>
References: <106475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106475#issuecomment-748239815
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay, the fix worked: https://hydra.nixos.org/build/133146064

@squalus and I just pushed 94bee1090426c1aaee8e20cc5bbb1e30da86c792 so you should now be able to update `ungoogled-chromium` by simply running `pkgs/applications/networking/browsers/chromium/update.py` ;)
