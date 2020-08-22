From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] printrun: 1.6.0 -> 2.0.0rc5
Date: Sat, 22 Aug 2020 11:07:34 +0000
Message-ID: <90272.rc475079392@nixpkgs.nixlore.dev>
In-Reply-To: <90272.patch.400213309ce3@nixpkgs.nixlore.dev>
References: <90272@nixpkgs.nixlore.dev> <90272.patch.400213309ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90272#discussion_r475079392
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/printrun/default.nix b/pkgs/applications/misc/printrun/default.nix
> @@ -1,17 +1,17 @@
> [...]
> +  name = "printrun";
>  
>    src = fetchFromGitHub {
>      owner = "kliment";
>      repo = "Printrun";
> -    rev = name;
> -    sha256 = "09ijv8h4k5h15swg64s7igamvynawz7gdi7hiymzrzywdvr0zwsa";
> +    rev = "e6217288fbdf8515698f6814fb9dc444f73869cc";

```suggestion
    rev = "${pname}-${version}";
```
