From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgoss: init at 0.3.16
Date: Sat, 29 May 2021 01:04:25 +0000
Message-ID: <124077.rc641868242@nixpkgs.nixlore.dev>
In-Reply-To: <124077.patch.5f991f366fa1@nixpkgs.nixlore.dev>
References: <124077@nixpkgs.nixlore.dev> <124077.patch.5f991f366fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124077#discussion_r641868242
X-GitHub-Login: SuperSandro2000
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

```suggestion
    install -d extras/dgoss/dgoss $out/bin
```
