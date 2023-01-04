From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenith: re-enable aarch64-darwin
Date: Wed, 04 Jan 2023 00:37:49 +0000
Message-ID: <179269.c1370366071@nixpkgs.nixlore.dev>
In-Reply-To: <179269@nixpkgs.nixlore.dev>
References: <179269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179269#issuecomment-1370366071
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidarmstronglewis

```nix
  # remove cargo config so it can find the linker on aarch64-linux
  postPatch = ''
    rm .cargo/config
  '';
```
