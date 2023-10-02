From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nfft: init at 3.5.3
Date: Mon, 02 Oct 2023 03:04:52 +0000
Message-ID: <257443.rc1342250394@nixpkgs.nixlore.dev>
In-Reply-To: <257443@nixpkgs.nixlore.dev>
References: <257443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257443#discussion_r1342250394
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nfft/default.nix b/pkgs/development/libraries/nfft/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "nfft";
> +  version = "3.5.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "NFFT";
> +    repo = "nfft";
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-HR8ME9PVC+RAv1GIgV2vK6eLU8Wk28+rSzbutThBv3w=";

```suggestion
    hash = "sha256-HR8ME9PVC+RAv1GIgV2vK6eLU8Wk28+rSzbutThBv3w=";
```
