From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Sun, 30 Oct 2022 10:19:31 +0000
Message-ID: <179406.c1296201510@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1296201510
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`t-rex` doesn't yet seem to like 3.5:

```
No pre-built bindings available for GDAL version 3.5. Use `--features bindgen` to generate your own bindings.
```

So we'll either need to do some cargo-hacking or keep 3.4 around.
