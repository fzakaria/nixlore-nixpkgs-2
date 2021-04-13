From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ignite: init at 0.9.0
Date: Tue, 13 Apr 2021 00:38:27 +0000
Message-ID: <119261.rc612045290@nixpkgs.nixlore.dev>
In-Reply-To: <119261.rc611962585@nixpkgs.nixlore.dev>
References: <119261@nixpkgs.nixlore.dev> <119261.rc611962585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119261#discussion_r612045290
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/ignite/default.nix b/pkgs/applications/virtualization/ignite/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  propagatedBuildInputs = [
> +    cni-plugins
> +    firecracker
> +    containerd
> +    runc
> +  ];

Done!
