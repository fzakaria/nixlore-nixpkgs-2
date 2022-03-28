From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reicast: remove && flycast: init at 1.2
Date: Mon, 28 Mar 2022 14:26:07 +0000
Message-ID: <163209.rc836492514@nixpkgs.nixlore.dev>
In-Reply-To: <163209.rc835914075@nixpkgs.nixlore.dev>
References: <163209@nixpkgs.nixlore.dev> <163209.rc835914075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163209#discussion_r836492514
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/flycast/default.nix b/pkgs/applications/emulators/flycast/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "flyinghead";
> +    repo = "flycast";
> +    rev = "v${version}";
> +    sha256 = "sha256-MzHAGK++oukIs84OR/l6gBwCJssdi8Iyte5Rtro2+Q0=";
> +    fetchSubmodules = true;

Yes:
```
flycast> -- Found SDL2: /nix/store/xqikpb1nlipsj6jqvn03z1z969jb404v-SDL2-2.0.14/lib/libSDL2.so
```
