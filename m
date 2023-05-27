From: "fehrenbach" <fehrenbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: 2023-01-31 -> 2023-05-22
Date: Sat, 27 May 2023 12:14:57 +0000
Message-ID: <234221.rc1207923591@nixpkgs.nixlore.dev>
In-Reply-To: <234221.patch.b6d13a0d7fce@nixpkgs.nixlore.dev>
References: <234221@nixpkgs.nixlore.dev> <234221.patch.b6d13a0d7fce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234221#discussion_r1207923591
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/frink/default.nix b/pkgs/development/tools/frink/default.nix
> @@ -8,12 +8,12 @@
> [...]
>      # Upstream does not provide versioned download links
> -    url = "https://web.archive.org/web/20230202134810/https://frinklang.org/frinkjar/frink.jar";
> -    sha256 = "sha256-xs1FQvFPgeAxscAiwBBP8N8aYe0OlsYbH/vbzzCbYZc=";
> +    url = "https://web.archive.org/web/20230526123219/https://frinklang.org/frinkjar/frink.jar";
> +    sha256 = "sha256-IgINJvt9G5f1HELKhV5BHIu9NoA8STDqNg/dVTFzK0Y=";
>    };
>  
>    dontUnpack = true;

```suggestion
  dontUnpack = true;
  
  nativeBuildInputs = [ jdk ];
```
