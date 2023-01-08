From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: 2022.20 -> 2023.01
Date: Sun, 08 Jan 2023 18:47:51 +0000
Message-ID: <208787.rc1064186376@nixpkgs.nixlore.dev>
In-Reply-To: <208787.patch.dcaed354bd52@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev> <208787.patch.dcaed354bd52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787#discussion_r1064186376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/vlang/default.nix b/pkgs/development/compilers/vlang/default.nix
> @@ -1,35 +1,43 @@
> [...]
> +  version = "weekly.2023.01";
>  
>    src = fetchFromGitHub {
>      owner = "vlang";
>      repo = "v";
>      rev = version;
> -    sha256 = "1isbyfs98bdbm2qjf7q4bqbpsmdiqlavn3gznwr12bkvhnsf4j3x";
> +    sha256 = "G/8SF0g/YY0kmDdVSTzuI5ksrrwaFuhxZILIIGRdbyw=";

```suggestion
    sha256 = "sha256-baHN9m2vrjPH0cIf7WoHcH5JH1HUFNpabQklY0jjKgQ=";
```
