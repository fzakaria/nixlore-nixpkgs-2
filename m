From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubectl-gadget: init at 0.14.0
Date: Mon, 20 Mar 2023 12:59:37 +0000
Message-ID: <222164.rc1142076424@nixpkgs.nixlore.dev>
In-Reply-To: <222164.patch.94c11d33343d@nixpkgs.nixlore.dev>
References: <222164@nixpkgs.nixlore.dev> <222164.patch.94c11d33343d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222164#discussion_r1142076424
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubectl-gadget/default.nix b/pkgs/applications/networking/cluster/kubectl-gadget/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "inspektor-gadget";
> +    repo = "inspektor-gadget";
> +    rev = "v${version}";
> +    sha256 = "sha256:16i9biyvzkpgxyfb41afaarnlm59vy02nspln5zq69prg6mp8rwa";
> +  };
> +
> +  vendorSha256 = "sha256-Kj8gP5393++nPeX38TX6duB9OO/ql7hpRA5gTTtTl+M=";

Please use `hash` and `vendorHash` whenever possible.
