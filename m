From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefirst: init at 2.0.8
Date: Thu, 11 May 2023 12:58:36 +0000
Message-ID: <231228.rc1191145936@nixpkgs.nixlore.dev>
In-Reply-To: <231228.patch.f7e248bb6a3c@nixpkgs.nixlore.dev>
References: <231228@nixpkgs.nixlore.dev> <231228.patch.f7e248bb6a3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231228#discussion_r1191145936
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubefirst/default.nix b/pkgs/applications/networking/cluster/kubefirst/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kubefirst";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-JGseXRUehRuH1kuTfmkAJcfRN3vM0zN7K8pnOfJ0LAs=";
> +  };
> +
> +  doCheck = false;

This should probably be placed under `ldflags`. Otherwise, LGTM.
