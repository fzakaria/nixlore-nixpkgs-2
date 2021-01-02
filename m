From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcimem: init at unstable-2018-08-29
Date: Sat, 02 Jan 2021 23:01:16 +0000
Message-ID: <108267.rc550930575@nixpkgs.nixlore.dev>
In-Reply-To: <108267.patch.fac1372074a8@nixpkgs.nixlore.dev>
References: <108267@nixpkgs.nixlore.dev> <108267.patch.fac1372074a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108267#discussion_r550930575
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pcimem/default.nix b/pkgs/os-specific/linux/pcimem/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  installPhase = ''
> +    install -D pcimem "$out/bin/pcimem"
> +    install -D README "$out/doc/README"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = ''a simple method of reading and writing to memory registers on a PCI card'';

```suggestion
    description = "Simple method of reading and writing to memory registers on a PCI card";
```
