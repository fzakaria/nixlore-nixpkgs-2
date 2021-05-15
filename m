From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412, switch to meson
Date: Sat, 15 May 2021 17:53:58 +0000
Message-ID: <122086.rc632987924@nixpkgs.nixlore.dev>
In-Reply-To: <122086.rc631737477@nixpkgs.nixlore.dev>
References: <122086@nixpkgs.nixlore.dev> <122086.rc631737477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122086#discussion_r632987924
X-GitHub-Login: jtojnar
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

And I would not use the `hash` attribute yet, since [`fetchgit` does not support it](https://github.com/NixOS/nixpkgs/pull/79987).
