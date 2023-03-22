From: "katanallama" <katanallama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 17:06:27 +0000
Message-ID: <221652.c1479948412@nixpkgs.nixlore.dev>
In-Reply-To: <221652@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#issuecomment-1479948412
X-GitHub-Login: katanallama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @breakds @ConnorBaker Thank you for your help! I tested this sample. It works. https://gist.github.com/junjihashimoto/76f73f118289a5c33f4e311b66a7677a

I gave this a shot along with https://github.com/NixOS/nixpkgs/pull/222273 

Triton appeared to build but when I ran the sample test above, resulted in [this](https://gist.github.com/katanallama/4e06946e084bcdbdb48d47e7f58191e8). 

When trying to import triton: 
```ImportError: /nix/store/yiflcg7zmirny3654g8l8f85sz958gqk-gcc-11.3.0-lib/lib64/libstdc++.so.6: version `GLIBCXX_3.4.30' not found (required by /nix/store/m2i94jljh4bdjk06rqvfmzpxm3nwk2nm-python3-3.10.10-env/lib/python3.10/site-packages/triton/_C/libtriton.so)```
