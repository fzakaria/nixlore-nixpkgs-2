From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tap-plugins: init at 1.0.1
Date: Thu, 07 Jan 2021 23:22:23 +0000
Message-ID: <90580.rc553650368@nixpkgs.nixlore.dev>
In-Reply-To: <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
References: <90580@nixpkgs.nixlore.dev> <90580.patch.5e0cf323e7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90580#discussion_r553650368
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tap-plugins/default.nix b/pkgs/applications/audio/tap-plugins/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/tomszilagyi/tap-plugins/archive/v${version}.tar.gz";
> +    sha256 = "1fzcsccblz5wlp5imirz2as0997y2dqdi93wf6r9sn03m6z35jc9";
> +  };
> +
> +  buildInputs = [ ladspa-sdk ];
> +
> +  installPhase = ''

```suggestion
  preInstall = ''
```
