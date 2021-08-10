From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squeak: 4.10.2.2614 -> 5.3-19459
Date: Tue, 10 Aug 2021 01:41:10 +0000
Message-ID: <133310.rc685629438@nixpkgs.nixlore.dev>
In-Reply-To: <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
References: <133310@nixpkgs.nixlore.dev> <133310.patch.cd738002023b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133310#discussion_r685629438
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
> @@ -1,33 +1,195 @@
> [...]
> +    dos2unix
> +    file
> +    gzip
> +    perl
> +    pkg-config
> +  ];
> +  buildInputs = [
> +    alsaLib

```suggestion
    alsa-lib
```
