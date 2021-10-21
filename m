From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Thu, 21 Oct 2021 11:08:53 +0000
Message-ID: <142368.rc733567618@nixpkgs.nixlore.dev>
In-Reply-To: <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.patch.32e10ca78a45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733567618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lpcnetfreedv/default.nix b/pkgs/development/libraries/lpcnetfreedv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "http://rowetel.com/downloads/deep/lpcnet_${dataVersion}.tgz";
> +    sha256 = "1j1695hm2pg6ri611f9kr3spm4yxvpikws55z9zxizai8y94152h";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ codec2 ];
> +
> +  patchPhase = ''

```suggestion
  postPatch = ''
```
