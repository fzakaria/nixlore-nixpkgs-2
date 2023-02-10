From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add OpenPrinting Printer Applications and support libraries (for PPD-less CUPS)
Date: Fri, 10 Feb 2023 22:15:05 +0000
Message-ID: <211615.rc1103305629@nixpkgs.nixlore.dev>
In-Reply-To: <211615.patch.c3998e13d06b@nixpkgs.nixlore.dev>
References: <211615@nixpkgs.nixlore.dev> <211615.patch.c3998e13d06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211615#discussion_r1103305629
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/printing/pappl-retrofit/default.nix b/pkgs/applications/printing/pappl-retrofit/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +      inherit homepage;
> +      changelog = "${homepage}/releases/tag/${version}";
> +      license = licenses.asl20;
> +      maintainers = with maintainers; [ tmarkus ];
> +      platforms = platforms.unix;
> +    };
> +}
> +

```suggestion
  meta = with lib; rec {
    description = "PPD/Classic CUPS driver retro-fit Printer Application Library";
    homepage = "https://github.com/OpenPrinting/pappl-retrofit";
    changelog = "${homepage}/releases/tag/${version}";
    license = licenses.asl20;
    maintainers = with maintainers; [ tmarkus ];
    platforms = platforms.unix;
  };
}
```
same as below
