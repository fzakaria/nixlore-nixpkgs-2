From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libctl: init at 4.5.1
Date: Wed, 16 Mar 2022 15:51:25 +0000
Message-ID: <164369.rc828175906@nixpkgs.nixlore.dev>
In-Reply-To: <164369.patch.9cdf795143a2@nixpkgs.nixlore.dev>
References: <164369@nixpkgs.nixlore.dev> <164369.patch.9cdf795143a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164369#discussion_r828175906
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libctl/default.nix b/pkgs/development/libraries/libctl/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "uOydBWYPXSBUi+4MM6FNx6B5l2to7Ny9Uc1MMTV9bGA=";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook guile pkg-config gfortran ];
> +  configureFlags = [ "--enable-shared" ];
> +  meta = with lib; {

```suggestion

  meta = with lib; {
```
(the blank line is not necessary but increases readability of the code)
