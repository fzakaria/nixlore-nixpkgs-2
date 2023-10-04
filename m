From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clarity-city: init at 1.0.0
Date: Wed, 04 Oct 2023 12:21:20 +0000
Message-ID: <258967.rc1345706988@nixpkgs.nixlore.dev>
In-Reply-To: <258967.r1657398910@nixpkgs.nixlore.dev>
References: <258967@nixpkgs.nixlore.dev> <258967.r1657398910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258967#discussion_r1345706988
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/clarity-city/default.nix b/pkgs/data/fonts/clarity-city/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "clarity-city";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "vmware";
> +    repo = "clarity-city";
> +    rev = "v${version}";
> +    sha256 = "sha256-1POSdd2ICnyNNmGadIujezNK8qvARD0kkLR4yWjs5kA=";

```suggestion
    hash = "sha256-1POSdd2ICnyNNmGadIujezNK8qvARD0kkLR4yWjs5kA=";
```
