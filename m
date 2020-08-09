From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-prune-snapshots: init at 1.1.0
Date: Sun, 09 Aug 2020 18:16:25 +0000
Message-ID: <94955.rc467612874@nixpkgs.nixlore.dev>
In-Reply-To: <94955.patch.ac103f8c52d1@nixpkgs.nixlore.dev>
References: <94955@nixpkgs.nixlore.dev> <94955.patch.ac103f8c52d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94955#discussion_r467612874
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-prune-snapshots/default.nix b/pkgs/tools/backup/zfs-prune-snapshots/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "09dz9v6m47dxfvfncz0k926dqfhagm87kd33dcw66cbw15ac3spx";
> +  };
> +
> +  nativeBuildInputs = [ go-md2man ];
> +
> +  buildPhase = ''
> +    make man
> +  '';

```suggestion
  makeTargets = [ "man" ];
```
