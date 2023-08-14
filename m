From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensnitch: 1.6.1 -> 1.6.2, opensnitch-ui: 1.6.1 -> 1.6.2
Date: Mon, 14 Aug 2023 11:15:59 +0000
Message-ID: <248510.rc1293333696@nixpkgs.nixlore.dev>
In-Reply-To: <248510.patch.e2576c94b84b@nixpkgs.nixlore.dev>
References: <248510@nixpkgs.nixlore.dev> <248510.patch.e2576c94b84b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248510#discussion_r1293333696
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
> @@ -17,13 +17,13 @@
> [...]
> +  version = "1.6.2";
>  
>    src = fetchFromGitHub {
>      owner = "evilsocket";
>      repo = "opensnitch";
>      rev = "v${version}";
> -    sha256 = "sha256-yEo5nga0WTbgZm8W2qbJcTOO4cCzFWrjRmTBCFH7GLg=";
> +    sha256 = "sha256-1ArwbewgZuoDF2lxY720yFQSsTuLR0WkS8vsTCr2FL4=";

```suggestion
    hash = "sha256-1ArwbewgZuoDF2lxY720yFQSsTuLR0WkS8vsTCr2FL4=";
```
