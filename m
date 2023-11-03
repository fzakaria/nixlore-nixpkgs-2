From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringing-lib: init at 0-unstable-2024-05-31
Date: Fri, 03 Nov 2023 12:58:01 +0000
Message-ID: <210560.rc1381647499@nixpkgs.nixlore.dev>
In-Reply-To: <210560.r1712619217@nixpkgs.nixlore.dev>
References: <210560@nixpkgs.nixlore.dev> <210560.r1712619217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210560#discussion_r1381647499
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ringing-lib/default.nix b/pkgs/applications/misc/ringing-lib/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  buildInputs = [ readline xercesc ];
> +
> +  meta = with lib; {
> +    description = "Library of C++ classes and utilities for change ringing";
> +    homepage = "https://ringing-lib.github.io/";
> +    license = with licenses; [ gpl2Plus lgpl2Plus ];
> +    maintainers = with maintainers; [ jshholland ];
> +  };

```suggestion
    platforms = platforms.linux;
  };
```
Doesn't build successfully on MacOS.
