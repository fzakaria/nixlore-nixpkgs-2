From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aeskeyfind: init at 1.0
Date: Thu, 31 Mar 2022 08:44:45 +0000
Message-ID: <166420.rc839337995@nixpkgs.nixlore.dev>
In-Reply-To: <166420.patch.f26d63e26524@nixpkgs.nixlore.dev>
References: <166420@nixpkgs.nixlore.dev> <166420.patch.f26d63e26524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166420#discussion_r839337995
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aeskeyfind/default.nix b/pkgs/tools/security/aeskeyfind/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  pname = "aeskeyfind";
> +  version = "1.0";
> +
> +  src = fetchurl {
> +    url = "https://citpsite.s3.amazonaws.com/memory-content/src/aeskeyfind-${version}.tar.gz";
> +    sha256 = "sha256-FBflwbYehruVJ9sfW+4ZlaDuqCR12zy8iA4Ev3Bgg+Q=";
> +  };
> +  installPhase = ''

```suggestion
  };

  installPhase = ''
```
