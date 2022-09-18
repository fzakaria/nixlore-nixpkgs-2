From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-terraforming: init at 0.8.5
Date: Sun, 18 Sep 2022 15:49:38 +0000
Message-ID: <191522.rc973740348@nixpkgs.nixlore.dev>
In-Reply-To: <191522.patch.fbbdf71922b7@nixpkgs.nixlore.dev>
References: <191522@nixpkgs.nixlore.dev> <191522.patch.fbbdf71922b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191522#discussion_r973740348
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cf-terraforming/default.nix b/pkgs/tools/misc/cf-terraforming/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "cf-terraforming";
> +  version = "0.8.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "cloudflare";
> +    repo = pname;

Reads a bit nicer I think:
```suggestion
    repo = "cf-terraforming";
```
