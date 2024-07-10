From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charasay: init at 2.0.0
Date: Wed, 10 Jul 2024 00:03:02 +0000
Message-ID: <234029.rc1671374941@nixpkgs.nixlore.dev>
In-Reply-To: <234029.patch.44ac2336097f@nixpkgs.nixlore.dev>
References: <234029@nixpkgs.nixlore.dev> <234029.patch.44ac2336097f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234029#discussion_r1671374941
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/charasay/default.nix b/pkgs/tools/misc/charasay/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postPatch = ''
> +    rm .cargo/config.toml
> +  '';
> +
> +  postInstall = ''
> +    installShellCompletion --cmd himalaya \

ehm. himalaya? (I' know, I'm late to the party.)
