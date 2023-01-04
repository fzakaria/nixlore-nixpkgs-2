From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rlottie: unbreak on aarch64-darwin
Date: Wed, 04 Jan 2023 17:06:48 +0000
Message-ID: <209020.c1371191938@nixpkgs.nixlore.dev>
In-Reply-To: <209020@nixpkgs.nixlore.dev>
References: <209020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209020#issuecomment-1371191938
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library has no binary output on my machine. `lottieconverter` does, however:

```bash
$ nix-build -A lottieconverter
/nix/store/zhn3mfq047ls7vk6ahwpji142d73zmm3-lottieconverter-0.2

$ result/bin/lottieconverter    
Usage: result/bin/lottieconverter input_file|- output_file|- png|pngs|gif [resolution(128x128)] [param]
```
