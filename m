From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv unpacker cannot unpack .nar, .nar.gz, nar.xz
Date: Thu, 09 Sep 2021 16:32:49 +0000
Message-ID: <136931.c916256478@nixpkgs.nixlore.dev>
In-Reply-To: <136931@nixpkgs.nixlore.dev>
References: <136931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136931#issuecomment-916256478
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> curl https://cache.nixos.org/nar/0h1sz9dlrxw377a01daqq83v0w5kq6f6gzhjp1ldj1v4iw49zkib.nar.xz \
>   | unxz \
>   | nix-store --restore ./hello-restore
> ```

this is not sandbox-friendly way to unpack archives
