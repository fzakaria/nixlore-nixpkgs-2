From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] losslessaudiochecker: init at 2.0.5
Date: Wed, 27 Oct 2021 21:28:36 +0000
Message-ID: <143227.rc737860357@nixpkgs.nixlore.dev>
In-Reply-To: <143227.rc737854931@nixpkgs.nixlore.dev>
References: <143227@nixpkgs.nixlore.dev> <143227.rc737854931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143227#discussion_r737860357
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/losslessaudiochecker/default.nix b/pkgs/applications/audio/losslessaudiochecker/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "https://losslessaudiochecker.com/dl/LAC-Linux-64bit.tar.gz";
> +    sha256 = "1i1zbl7sqwxwmhw89lgz922l5k85in3y76zb06h8j3zd0lb20wkq";
> +  };
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  unpackPhase = ''

`setSourceRoot = "sourceRoot=$PWD"` is the correct workaround as far as i remember.
