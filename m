From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pid1: init at 0.1.2
Date: Wed, 04 Oct 2023 13:09:24 +0000
Message-ID: <258928.rc1345771615@nixpkgs.nixlore.dev>
In-Reply-To: <258928.r1657495723@nixpkgs.nixlore.dev>
References: <258928@nixpkgs.nixlore.dev> <258928.r1657495723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258928#discussion_r1345771615
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/pid1/default.nix b/pkgs/applications/virtualization/pid1/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "fpco";
> +    repo = "pid1-rs";
> +    # Contains fixes for Cargo.lock. Should be updated to 0.1.2 when
> +    # that gets released.
> +    rev = "be6f061";
> +    sha256 = "sha256-n0EOGgy5ALB/LJAkBMzBcx7gyQtwtDJsSDEhquPXPaM=";

```suggestion
    hash = "sha256-n0EOGgy5ALB/LJAkBMzBcx7gyQtwtDJsSDEhquPXPaM=";
```
