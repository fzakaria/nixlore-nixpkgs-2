From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skytemple: 1.3.2 -> 1.3.10
Date: Thu, 14 Apr 2022 18:20:02 +0000
Message-ID: <162931.rc850696242@nixpkgs.nixlore.dev>
In-Reply-To: <162931.patch.2d23275e050e@nixpkgs.nixlore.dev>
References: <162931@nixpkgs.nixlore.dev> <162931.patch.2d23275e050e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162931#discussion_r850696242
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-desmume/default.nix b/pkgs/development/python-modules/py-desmume/default.nix
> @@ -3,33 +3,24 @@
> [...]
> -  '';
> -
>    buildInputs = [ GitPython libpcap SDL2 alsa-lib soundtouch openal ];
>    nativeBuildInputs = [ meson ninja pkg-config ];
>    propagatedBuildInputs = [ pillow pygobject3 ];
>  
> +  patchPhase = "ls .";
> +

```suggestion
```

That line probably shouldn't have been here.
