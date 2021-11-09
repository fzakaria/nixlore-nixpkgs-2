From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] OpenWebRX: init, nixos/openwebrx
Date: Tue, 09 Nov 2021 22:53:09 +0000
Message-ID: <145257.rc746108953@nixpkgs.nixlore.dev>
In-Reply-To: <145257.patch.5ab365c2a90d@nixpkgs.nixlore.dev>
References: <145257@nixpkgs.nixlore.dev> <145257.patch.5ab365c2a90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145257#discussion_r746108953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/openwebrx/default.nix b/pkgs/applications/radio/openwebrx/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "jketterl";
> +      repo = pname;
> +      rev = version;
> +      sha256 = "1j80zclg1cl5clqd00qqa16prz7cyc32bvxqz2mh540cirygq24w";
> +    };
> +

Please add a pythonImportsCheck.
