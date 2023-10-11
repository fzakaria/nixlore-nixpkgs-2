From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immersed-vr: init at 9.6
Date: Wed, 11 Oct 2023 06:52:53 +0000
Message-ID: <260362.rc1354273800@nixpkgs.nixlore.dev>
In-Reply-To: <260362.r1670130928@nixpkgs.nixlore.dev>
References: <260362@nixpkgs.nixlore.dev> <260362.r1670130928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260362#discussion_r1354273800
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/immersed-vr/default.nix b/pkgs/applications/misc/immersed-vr/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  extraPkgs = pkgs: with pkgs; [
> +    libthai
> +  ];
> +
> +  meta = with lib; {
> +    description = "A VR coworking platform";
> +    license = licenses.unfree;

```suggestion
    license = licenses.unfree;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
see https://nixos.org/manual/nixpkgs/stable/#sec-meta-sourceProvenance
