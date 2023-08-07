From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] turso-cli: init at 0.79.0
Date: Mon, 07 Aug 2023 01:08:21 +0000
Message-ID: <247244.rc1285294198@nixpkgs.nixlore.dev>
In-Reply-To: <247244.rc1285161387@nixpkgs.nixlore.dev>
References: <247244@nixpkgs.nixlore.dev> <247244.rc1285161387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247244#discussion_r1285294198
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/turso-cli/default.nix b/pkgs/development/tools/turso-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = "turso-cli";
> +    rev = "v${version}";
> +    hash = "sha256-5ucStAFe3lZgnGMI0fRw1E4T60+9nglNbZnzrjRmRgk=";
> +  };
> +
> +  vendorHash = "sha256-+F9I6+f7Sm5qhBAoXCMKjV/jFY0fyVIk0NKBQNNI+qM=";
> +
> +  doCheck = false;

Ok, can you please add a comment here explaining in one sentence why they are disabled?
