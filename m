From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bee: init at 0.4.2
Date: Sat, 23 Jan 2021 14:07:13 +0000
Message-ID: <109393.rc563156773@nixpkgs.nixlore.dev>
In-Reply-To: <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
References: <109393@nixpkgs.nixlore.dev> <109393.patch.3f144583c923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109393#discussion_r563156773
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/bee/bee-clef.nix b/pkgs/applications/networking/bee/bee-clef.nix
> @@ -0,0 +1,71 @@
> [...]
> +    homepage = "https://docs.ethswarm.org/docs/installation/bee-clef";
> +    description = "External signer for Ethereum Swarm Bee";
> +    longDescription = ''
> +clef is go-ethereum's external signer.
> +
> +bee-clef is a package that starts up a vanilla clef instance as a systemd service, but configured in such a way that is suitable for bee (relaxed security for automated operation).
> +
> +This package contains the files necessary to run the bee-clef service.

[indented strings](https://nixos.org/manual/nix/stable/#idm140737322056256) get rid of leading whitespace, so you can do this:

```suggestion
      clef is go-ethereum's external signer.
      
      bee-clef is a package that starts up a vanilla clef instance as a systemd service, but configured in such a way that is 
      suitable for bee (relaxed security for automated operation).

      This package contains the files necessary to run the bee-clef service.
```
