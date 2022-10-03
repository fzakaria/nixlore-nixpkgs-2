From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wesher: init at 0.2.6
Date: Mon, 03 Oct 2022 12:58:12 +0000
Message-ID: <194169.rc985752520@nixpkgs.nixlore.dev>
In-Reply-To: <194169.patch.5cb30bdd97e7@nixpkgs.nixlore.dev>
References: <194169@nixpkgs.nixlore.dev> <194169.patch.5cb30bdd97e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194169#discussion_r985752520
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/wesher/default.nix b/pkgs/servers/wesher/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "wesher";
> +  version = "0.2.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "costela";
> +    repo = pname;

For readabilities sake i think its better to spell this out instead
```suggestion
    repo = "wesher";
```
