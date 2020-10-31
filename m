From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mat2: init at 0.11.0
Date: Sat, 31 Oct 2020 14:27:31 +0000
Message-ID: <90160.rc515502423@nixpkgs.nixlore.dev>
In-Reply-To: <90160.patch.dac5c7b152e0@nixpkgs.nixlore.dev>
References: <90160@nixpkgs.nixlore.dev> <90160.patch.dac5c7b152e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90160#discussion_r515502423
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  version = "0.11.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "beb99965eb41ebe022b6abed941aa0d23882e26b4b4b48f94295911a637f90ff";
> +  };
> +
> +  # avoids AttributeError: module 'libmat2.archive' has no attribute 'ZipParser'

Please report upstream and add comment linking to report
