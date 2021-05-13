From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412, switch to meson
Date: Thu, 13 May 2021 11:15:04 +0000
Message-ID: <122086.rc631737477@nixpkgs.nixlore.dev>
In-Reply-To: <122086.patch.28f2476fe41f@nixpkgs.nixlore.dev>
References: <122086@nixpkgs.nixlore.dev> <122086.patch.28f2476fe41f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122086#discussion_r631737477
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -11,19 +12,23 @@
> [...]
> +  version = "20210412";
>  
>    src = fetchFromGitHub {
>      owner = "jnsh";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-P7YZTD5bAWNWepL7qsZZAMf8ujzNbHOj/SLx8Fw3bi4=";
> +    sha256 = "sha256-BNJirtBtdWsIzQfsJsZzg1zFbJEzZPq1j2qZ+1QjRH8=";

```suggestion
    hash = "sha256:BNJirtBtdWsIzQfsJsZzg1zFbJEzZPq1j2qZ+1QjRH8=";
```

I think this is the latest style.
