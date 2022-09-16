From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmopolitan: unstable-2022-03-22 -> 2.0.1
Date: Fri, 16 Sep 2022 16:21:04 +0000
Message-ID: <187412.rc973191897@nixpkgs.nixlore.dev>
In-Reply-To: <187412.patch.8febd612d194@nixpkgs.nixlore.dev>
References: <187412@nixpkgs.nixlore.dev> <187412.patch.8febd612d194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187412#discussion_r973191897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -24,11 +29,17 @@ stdenv.mkDerivation rec {
>    dontConfigure = true;
>    dontFixup = true;
>  
> +  postPatch = ''

```suggestion
  preCheck = ''
```

or is this compiled in at buildTime?
