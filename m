From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnnoise-plugin: 0.91 -> 1.03
Date: Wed, 19 Oct 2022 20:08:59 +0000
Message-ID: <195715.rc999889272@nixpkgs.nixlore.dev>
In-Reply-To: <195715.patch.dfcb1937b11c@nixpkgs.nixlore.dev>
References: <195715@nixpkgs.nixlore.dev> <195715.patch.dfcb1937b11c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195715#discussion_r999889272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rnnoise-plugin/default.nix b/pkgs/development/libraries/rnnoise-plugin/default.nix
> @@ -1,25 +1,67 @@
> [...]
>      repo = "noise-suppression-for-voice";
>      rev = "v${version}";
> -    sha256 = "11pwisbcks7g0mdgcrrv49v3ci1l6m26bbb7f67xz4pr1hai5dwc";
> +    sha256 = "sha256-1DgrpGYF7G5Zr9vbgtKm/Yv0HSdI7LrFYPSGKYNnNDQ=";
>    };
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [cmake pkg-config];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
