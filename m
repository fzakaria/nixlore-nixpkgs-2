From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mount-zip: init at 1.0.8
Date: Tue, 25 Jul 2023 01:06:10 +0000
Message-ID: <222982.rc1272893070@nixpkgs.nixlore.dev>
In-Reply-To: <222982.patch.754fd32de446@nixpkgs.nixlore.dev>
References: <222982@nixpkgs.nixlore.dev> <222982.patch.754fd32de446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222982#discussion_r1272893070
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mount-zip/default.nix b/pkgs/tools/filesystems/mount-zip/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pname = "mount-zip";
> +  version = "1.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "mount-zip";
> +    rev = "v${version}";
> +    sha256 = "+slN5eedSddYKgiNLq4KZ5BXwvGQw9859sVfkcIBYeo=";

Use `hash` instead of `sha256`
