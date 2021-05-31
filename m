From: "Hyzual" <Hyzual@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgoss: init at 0.3.16
Date: Mon, 31 May 2021 18:35:01 +0000
Message-ID: <124077.rc642633980@nixpkgs.nixlore.dev>
In-Reply-To: <124077.rc641868242@nixpkgs.nixlore.dev>
References: <124077@nixpkgs.nixlore.dev> <124077.rc641868242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124077#discussion_r642633980
X-GitHub-Login: Hyzual
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dgoss/default.nix b/pkgs/tools/misc/dgoss/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p "$out"/bin
> +    install extras/dgoss/dgoss "$out"/bin/dgoss

That produced an error: "extras/dgoss/dgoss already exists". I tried with `-D` option
