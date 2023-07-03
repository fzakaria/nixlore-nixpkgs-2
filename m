From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-sliding-sync: init at 0.99.3
Date: Mon, 03 Jul 2023 13:24:18 +0000
Message-ID: <241179.rc1250891242@nixpkgs.nixlore.dev>
In-Reply-To: <241179.patch.fe01e756ec0d@nixpkgs.nixlore.dev>
References: <241179@nixpkgs.nixlore.dev> <241179.patch.fe01e756ec0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241179#discussion_r1250891242
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/sliding-sync/default.nix b/pkgs/servers/matrix-synapse/sliding-sync/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    hash = "sha256-lmmOq0gkvrIXQmy3rbTga0cC85t0LWjDOqrH1NWUpdA=";
> +  };
> +
> +  vendorHash = "sha256-447P2TbBUEHmHubHiiZCrFVCj2/tmEuYFzLo27UyCk4=";
> +
> +  postInstall = ''
> +    rm $out/bin/testmigration
> +  '';

```suggestion
  subPackages = [ "cmd/syncv3" ];
```
