From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3.pkgs.ihatemoney: 4.2 -> 5.1.1
Date: Sun, 24 Oct 2021 15:01:17 +0000
Message-ID: <142743.rc735131280@nixpkgs.nixlore.dev>
In-Reply-To: <142743.rc735125901@nixpkgs.nixlore.dev>
References: <142743@nixpkgs.nixlore.dev> <142743.rc735125901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142743#discussion_r735131280
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/ihatemoney/server.crt b/nixos/tests/ihatemoney/server.crt
> @@ -0,0 +1,28 @@
> +-----BEGIN CERTIFICATE-----

No, security.pki.certificateFiles requires the certificate at build time: 
```
building '/nix/store/pynwhwdqkhj4n4858dc7wibs6cp5vpbf-ca-certificates.crt.drv'...
awk: fatal: cannot open file `/tmp/server.crt' for reading: No such file or directory
builder for '/nix/store/pynwhwdqkhj4n4858dc7wibs6cp5vpbf-ca-certificates.crt.drv' failed with exit code 2
```
