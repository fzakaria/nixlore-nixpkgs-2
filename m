From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nqptp: init at unstable-2022-09-12
Date: Fri, 02 Dec 2022 01:14:04 +0000
Message-ID: <203867.rc1037702333@nixpkgs.nixlore.dev>
In-Reply-To: <203867.patch.33c511a094f6@nixpkgs.nixlore.dev>
References: <203867@nixpkgs.nixlore.dev> <203867.patch.33c511a094f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203867#discussion_r1037702333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/nqptp/default.nix b/pkgs/tools/networking/nqptp/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "1.1-dev-168-g3444047";
> +  pname = "nqptp";
> +
> +  src = fetchFromGitHub {
> +    hash = "sha256-UPUYEX5YUl//OcsBKuGgKLaAMzn2F+ksNRQJ3/pkbKc=";
> +    rev = "476e69697d2ec1a28d399432aed23c580e3e570a";
> +    repo = pname;
> +    owner = "mikebrady";

```suggestion
    owner = "mikebrady";
    repo = pname;
    rev = "476e69697d2ec1a28d399432aed23c580e3e570a";
    hash = "sha256-UPUYEX5YUl//OcsBKuGgKLaAMzn2F+ksNRQJ3/pkbKc=";
```
