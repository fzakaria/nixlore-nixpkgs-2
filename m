From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flywheel-cli: init at 16.2.0
Date: Sun, 27 Mar 2022 16:31:28 +0000
Message-ID: <165458.rc835932041@nixpkgs.nixlore.dev>
In-Reply-To: <165458.rc835884387@nixpkgs.nixlore.dev>
References: <165458@nixpkgs.nixlore.dev> <165458.rc835884387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165458#discussion_r835932041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/flywheel-cli/default.nix b/pkgs/applications/science/biology/flywheel-cli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    x86_64-darwin = "darwin";
> +    x86_64-linux = "linux";
> +  }.${system} or throwSystem;
> +
> +  sha256 = {
> +    x86_64-darwin = "sha256-OIyEu3Hsobui9s5+T9nC10SxMw0MhgmTA4SN9Ridyzo=";
> +    x86_64-linux = "sha256-SxBjRd95hoh2zwX6IDnkZnTWVduQafPHvnWw8qTuM78=";
> +  }.${system} or throwSystem;

You want to overwrite src. I think you would need to do this anyway because overrideAttrsis not recursive.
