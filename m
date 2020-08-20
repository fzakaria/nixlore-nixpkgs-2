From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bomutils: init at 0.2
Date: Thu, 20 Aug 2020 18:41:21 +0000
Message-ID: <95841.rc474194891@nixpkgs.nixlore.dev>
In-Reply-To: <95841.patch.96b6e5bc1212@nixpkgs.nixlore.dev>
References: <95841@nixpkgs.nixlore.dev> <95841.patch.96b6e5bc1212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95841#discussion_r474194891
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/bomutils/default.nix b/pkgs/tools/archivers/bomutils/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sha256 = "1i7nhbq1fcbrjwfg64znz8p4l7662f7qz2l6xcvwd5z93dnmgmdr";
> +  };
> +
> +  makeFlags = [ "PREFIX=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/hogliux/bomutils";
> +    description = "Open source tools to create bill-of-materials files used in Mac OS X installers";

```suggestion
    description = "Open source tools to create bill-of-materials files used in macOS installers";
```
