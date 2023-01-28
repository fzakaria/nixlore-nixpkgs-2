From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] craftos-pc: 2.6.6 -> 2.7.3
Date: Sat, 28 Jan 2023 20:08:37 +0000
Message-ID: <208549.rc1089803943@nixpkgs.nixlore.dev>
In-Reply-To: <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
References: <208549@nixpkgs.nixlore.dev> <208549.patch.fb8cf494a107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208549#discussion_r1089803943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/craftos-pc/default.nix b/pkgs/applications/emulators/craftos-pc/default.nix
> @@ -14,29 +14,30 @@
> [...]
> +  inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "MCJack123";
>      repo = "craftos2";
>      rev = "v${version}";
> -    sha256 = "9lpAWYFli3/OBfmu2dQxKi+/TaHaBQNpZsCURvl0h/E=";
> +    sha256 = "sha256-unkQN8xTmDHYwjL9u/YozuZ8/FRU4BgrAsKSmQ1iGt4=";

```suggestion
    sha256 = "sha256-a7oMLfjZUkEWPjxDDywlSW4qLhcQrCXPPY2BEOgiafU=";
```
