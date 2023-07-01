From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sipexer: 1.0.3 -> 1.1.0
Date: Sat, 01 Jul 2023 21:11:40 +0000
Message-ID: <240929.rc1248977129@nixpkgs.nixlore.dev>
In-Reply-To: <240929.patch.82eda52d2a04@nixpkgs.nixlore.dev>
References: <240929@nixpkgs.nixlore.dev> <240929.patch.82eda52d2a04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240929#discussion_r1248977129
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sipexer/default.nix b/pkgs/tools/networking/sipexer/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "1.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "miconda";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-cM40hxHMBH0wT1prSRipAZscSBxkZX7riwCrnLQUT0k=";
> +    sha256 = "sha256-/AVOC8Tx5XMDiKmLBq2xUiJaA3K3TnWVXPE+Vzx862I=";

```suggestion
    hash = "sha256-/AVOC8Tx5XMDiKmLBq2xUiJaA3K3TnWVXPE+Vzx862I=";
```
