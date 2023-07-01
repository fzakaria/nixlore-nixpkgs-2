From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-cqhttp: 1.0.1 -> 1.1.0
Date: Sat, 01 Jul 2023 21:01:42 +0000
Message-ID: <240947.rc1248975268@nixpkgs.nixlore.dev>
In-Reply-To: <240947.patch.863f0ec663a6@nixpkgs.nixlore.dev>
References: <240947@nixpkgs.nixlore.dev> <240947.patch.863f0ec663a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240947#discussion_r1248975268
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/go-cqhttp/default.nix b/pkgs/servers/go-cqhttp/default.nix
> @@ -5,16 +5,16 @@
> [...]
> +  version = "1.1.0";
>  
>    src = fetchFromGitHub {
>      owner = "Mrs4s";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-Vc/k4mb1JramT2l+zu9zZQa65gP5XvgqUEQgle1vX8w=";
> +    sha256 = "sha256-/nmPiB2BHltguAJFHCvtS3oh/BttEH75GhgSa25cI3s=";

```suggestion
    hash = "sha256-/nmPiB2BHltguAJFHCvtS3oh/BttEH75GhgSa25cI3s=";
```
