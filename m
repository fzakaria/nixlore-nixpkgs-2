From: "lfdominguez-servinfo" <lfdominguez-servinfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Platformio does not work with esp-idf feature
Date: Mon, 24 Apr 2023 13:27:09 +0000
Message-ID: <227230.c1520159359@nixpkgs.nixlore.dev>
In-Reply-To: <227230@nixpkgs.nixlore.dev>
References: <227230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227230#issuecomment-1520159359
X-GitHub-Login: lfdominguez-servinfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I note this on my error (same error): The `pio` executable show to me this `python` executable path: `/nix/store/lyyf8kvn8fbgvwl9cypallvv032g47lr-python3-3.10.9/bin/python3.10`, but when i try manual on my shell this is the `python` used `/nix/store/0nblg2q3wprp8nzln1pvj5mi4shrz2hv-home-manager-path/bin/python3.10` that's a link to `/nix/store/j1b17hbzv5b5b9yjb0rk4pa6bklc0ggm-python3-3.10.9-env/bin/python3.10`, there are two differents paths, and on my system python is only on user env. Why platformio is not getting this last python3.10 and using own one? Maybe need to add as a dependency on nixpkg?
