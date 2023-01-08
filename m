From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: 2022.20 -> 2023.01
Date: Sun, 08 Jan 2023 18:47:39 +0000
Message-ID: <208787.rc1064186361@nixpkgs.nixlore.dev>
In-Reply-To: <208787.patch.dcaed354bd52@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev> <208787.patch.dcaed354bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787#discussion_r1064186361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -76,12 +96,32 @@ stdenv.mkDerivation rec {
> [...]
> +    {
> +      homepage = "https://vlang.io/";
> +      description = "Simple, fast, safe, compiled language for developing maintainable software";
> +      license = licenses.mit;
> +      maintainers = with maintainers; [ Madouura ];
> +      mainProgram = "v";
> +      platforms = platforms.all;
> +    };

```suggestion
  meta = with lib; {
    homepage = "https://vlang.io/";
    description = "Simple, fast, safe, compiled language for developing maintainable software";
    license = licenses.mit;
    maintainers = with maintainers; [ Madouura ];
    mainProgram = "v";
    platforms = platforms.unix;
  };
```
