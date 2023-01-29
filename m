From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Sun, 29 Jan 2023 15:30:45 +0000
Message-ID: <208549.rc1089990135@nixpkgs.nixlore.dev>
In-Reply-To: <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev> <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#discussion_r1089990135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -14,29 +14,30 @@
> [...]
>    };
>    craftos2-rom = fetchFromGitHub {
>      owner = "McJack123";
>      repo = "craftos2-rom";
> -    rev = "v2.6.6";
> -    sha256 = "VzIqvf83k121DxuH5zgZfFS9smipDonyqqhVgj2kgYw=";
> +    rev = "v${version}";
> +    sha256 = "sha256-UaachE3lonHrNaOPrM3oAIQ8Kq0NuryytS6/sypF6fw=";

```suggestion
    sha256 = "sha256-t76Yltx7vHNoAAFvNpYLKuwFja4On6M20upmG6w3C1M=";
```

You didn't generate the hashes correct. Did you maybe use some prefetch tool with the wrong arguments.
