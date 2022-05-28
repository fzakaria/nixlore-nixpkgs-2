From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: zxfer: init at 1.1.7
Date: Sat, 28 May 2022 10:48:59 +0000
Message-ID: <175047.rc884118720@nixpkgs.nixlore.dev>
In-Reply-To: <175047.patch.ad0e6c30503c@nixpkgs.nixlore.dev>
References: <175047@nixpkgs.nixlore.dev> <175047.patch.ad0e6c30503c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175047#discussion_r884118720
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/zxfer/default.nix b/pkgs/tools/filesystems/zxfer/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    sha256 = "11SQJcD3GqPYBIgaycyKkc62/diVKPuuj2Or97j+NZY=";
> +    rev = "v${version}";
> +    repo = "zxfer";
> +    owner = "allanjude";
> +  };
> +
> +  buildInputs = [ coreutils gawk gnused gnugrep openssh rsync ];
> +  nativebuildInputs = [ gzip ];

Also, one per line.

```suggestion
  nativebuildInputs = [
    gzip
  ];
  
  buildInputs = [
    coreutils
    gawk
    gnused
    gnugrep
    openssh
    rsync
  ];
```
