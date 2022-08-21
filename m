From: "ethanabrooks" <ethanabrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ERROR: Could not find a version that satisfies the requirement packaging (from > ERROR: No matching distribution found for packaging
Date: Sun, 21 Aug 2022 00:23:36 +0000
Message-ID: <186352.c1221435890@nixpkgs.nixlore.dev>
In-Reply-To: <186352@nixpkgs.nixlore.dev>
References: <186352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186352#issuecomment-1221435890
X-GitHub-Login: ethanabrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I've made some more progress toward getting `ml-collections` installed but now getting this error:
```
error: collision between `/nix/store/xcny1kcg647iclpmjss080xzrgj52isv-python3.9-optax-0.1.3/lib/python3.9/site-packages/docs/conf.py' and `/nix/store/7g5p3xfwqq4pv6g1m1f7247pnv2qblv9-python3.9-ml-collections-0.1.1/lib/python3.9/site-packages/docs/conf.py'
```
[flake.nix](https://gist.github.com/ethanabrooks/183154b66bd05c5f1911b20168838da7)
[pyproject.toml](https://gist.github.com/ethanabrooks/490b47c1ef374ad0bc87c87dde473bd7)
[poetry.lock](https://gist.github.com/ethanabrooks/f1eed84655cddf9066714157fc72572d)
