From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] brscan5: init at 1.2.6-0
Date: Tue, 18 May 2021 10:52:03 +0000
Message-ID: <123426.rc634265485@nixpkgs.nixlore.dev>
In-Reply-To: <123426.patch.14bf8f109be9@nixpkgs.nixlore.dev>
References: <123426@nixpkgs.nixlore.dev> <123426.patch.14bf8f109be9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123426#discussion_r634265485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix
> @@ -0,0 +1,69 @@
> [...]
> +    printf '${addAllNetDev netDevices}\n'
> +
> +    ${addAllNetDev netDevices}
> +  '';
> +
> +  installPhase = ":";
> +
> +  dontStrip = true;

Why are we not striping?
