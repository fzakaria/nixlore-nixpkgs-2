From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mat2: Init at 0.12.0
Date: Mon, 08 Feb 2021 19:33:27 +0000
Message-ID: <112413.rc572314273@nixpkgs.nixlore.dev>
In-Reply-To: <112413.patch.14834cab2580@nixpkgs.nixlore.dev>
References: <112413@nixpkgs.nixlore.dev> <112413.patch.14834cab2580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112413#discussion_r572314273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mat2/default.nix b/pkgs/tools/misc/mat2/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # Test runner seems to have incorrect PATH
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = "https://0xacab.org/jvoisin/${pname}";
> +    description = "Metadata Anonymisation Toolkit — remove metadata from various media formats";
> +
> +    license = licenses.lgpl3Plus;

```suggestion
    description = "Metadata Anonymisation Toolkit — remove metadata from various media formats";
    license = licenses.lgpl3Plus;
```
