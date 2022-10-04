From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scribe: init at unstable-2022-03-12
Date: Tue, 04 Oct 2022 13:54:50 +0000
Message-ID: <165022.rc986899104@nixpkgs.nixlore.dev>
In-Reply-To: <165022.patch.3f04feb20242@nixpkgs.nixlore.dev>
References: <165022@nixpkgs.nixlore.dev> <165022.patch.3f04feb20242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165022#discussion_r986899104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scribe/default.nix b/pkgs/servers/scribe/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  format = "crystal";
> +  shardsFile = ./shards.nix;
> +  crystalBinaries.scribe.src = "src/scribe.cr";
> +  crystalBinaries.lucky_tasks.src = "tasks.cr";
> +
> +  buildInputs = [ openssl ];
> +  doCheck = false; # require postgresql
> +  doInstallCheck = false; # freeze

freeze?
