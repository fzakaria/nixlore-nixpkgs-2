From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.jax` build failure on x86_64-linux as of `b7a30876`
Date: Sat, 18 Mar 2023 07:05:16 +0000
Message-ID: <221739.c1474754347@nixpkgs.nixlore.dev>
In-Reply-To: <221739@nixpkgs.nixlore.dev>
References: <221739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221739#issuecomment-1474754347
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
stderr: E   ImportError: /nix/store/yiflcg7zmirny3654g8l8f85sz958gqk-gcc-11.3.0-lib/lib/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/m01gqbliqk465vq4iggzbsgq9imp6pfv-python3.9-scipy-1.10.1/lib/python3.9/site-packages/scipy/optimize/_highs/_highs_wrapper.cpython-39-x86_64-linux-gnu.so)
[8053](https://github.com/samuela/nixpkgs-upkeep/actions/runs/4452616197/jobs/7820408173#step:11:8054)
```
strikes again
