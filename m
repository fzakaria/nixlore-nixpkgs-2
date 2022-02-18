From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ffcv: init at 0.0.3
Date: Fri, 18 Feb 2022 21:21:24 +0000
Message-ID: <160441.c1045204722@nixpkgs.nixlore.dev>
In-Reply-To: <160441@nixpkgs.nixlore.dev>
References: <160441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160441#issuecomment-1045204722
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly enough, `$out/${python.sitePackages}` is `/nix/store/n6ck59zm07s8qk4j1szwlq9jys35n7ks-python3.9-ffcv-0.0.3/lib/python3.9/site-packages` and the file does exist in there: `$out/${python.sitePackages}/ffcv/_libffcv.cpython-39-x86_64-linux-gnu.so`. I guess for some reason it can't be loaded in the nix build environment... possibly because it tries to access CUDA stuff?
