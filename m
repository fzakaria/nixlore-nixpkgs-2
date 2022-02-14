From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad-pack: init at nightly
Date: Mon, 14 Feb 2022 03:02:42 +0000
Message-ID: <154319.rc805474679@nixpkgs.nixlore.dev>
In-Reply-To: <154319.rc805410243@nixpkgs.nixlore.dev>
References: <154319@nixpkgs.nixlore.dev> <154319.rc805410243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154319#discussion_r805474679
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad-pack/default.nix b/pkgs/applications/networking/cluster/nomad-pack/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    inherit rev;
> +    sha256 = "sha256-0hvnGdUT72sWvMER67ZBxcC+VTbuFMIos2NudOjeTB8=";
> +  };
> +
> +  vendorSha256 = "sha256-wmoXZIogKj4i9+AsEjY7QaT2Tn4LQyGQcEFHrRO0W9s=";
> +
> +  # skip running go tests as they fail due to read-only filesystem
> +  doCheck = false;

thanks for the review :)

I've updated the comment to note that internet access is required for tests.
