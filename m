From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] juliaup: init at 1.6.12
Date: Tue, 16 Jan 2024 10:17:22 +0000
Message-ID: <184592.c1893446494@nixpkgs.nixlore.dev>
In-Reply-To: <184592@nixpkgs.nixlore.dev>
References: <184592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184592#issuecomment-1893446494
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to setup juliaup with this, but run into similar things as were already mentioned, especially that juliaup is not only installing different julia versions, but is also self-updating by default.

The official juliaup site also recommends against using OS-specific juliaup installations as of now.
> As of now, we strongly recommend to install Juliaup via the Windows Store or `curl` command above rather than through OS-specific software repositories


Here the curl command which actually worked for me on nixos.

> Juliaup can be installed on Linux or Mac by executing
    ```
    curl -fsSL https://install.julialang.org | sh
    ```
> in a shell.


Until JuliaUp has stable support for Linux OS package manager, I would put a juliaup nix-package on hold.
