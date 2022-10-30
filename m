From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei: init at 0.1.0
Date: Sun, 30 Oct 2022 08:54:08 +0000
Message-ID: <198521.rc1008815428@nixpkgs.nixlore.dev>
In-Reply-To: <198521.patch.566fb969874e@nixpkgs.nixlore.dev>
References: <198521@nixpkgs.nixlore.dev> <198521.patch.566fb969874e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198521#discussion_r1008815428
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/frei/default.nix b/pkgs/tools/misc/frei/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-9CV6B7fRHXl73uI2JRv3RiaFczLHHBOd7/8UoCAwK6w=";
> +  };
> +
> +  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +
> +  meta = with lib; {
> +    description = "Modern replacement for `free`";

```suggestion
    description = "Modern replacement for free";
```
