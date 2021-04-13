From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] rustup: 1.22.1 -> 1.23.1
Date: Tue, 13 Apr 2021 02:44:12 +0000
Message-ID: <118897.c818390362@nixpkgs.nixlore.dev>
In-Reply-To: <118897@nixpkgs.nixlore.dev>
References: <118897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118897#issuecomment-818390362
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the build is failing on darwin, however the logs don't provide much help
```
error: builder for '/nix/store/fniv6kfskyiyy9rrm61zynmf8nx9jb3f-rustup-1.23.1.drv' failed with exit code 101;
       last 10 log lines:
       >
       > --- stderr
       >
       >
       > error occurred: No such file or directory (os error 2)
       >
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
       For full logs, run 'nix log /nix/store/fniv6kfskyiyy9rrm61zynmf8nx9jb3f-rustup-1.23.1.drv'.
```
my nixpkgs-review is stuck when the build fails, so I can get the full logs unfortunately
