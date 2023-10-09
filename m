From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayidle: init at 0.1.1
Date: Mon, 09 Oct 2023 19:07:03 +0000
Message-ID: <260021.rc1350709099@nixpkgs.nixlore.dev>
In-Reply-To: <260021.rc1350700005@nixpkgs.nixlore.dev>
References: <260021@nixpkgs.nixlore.dev> <260021.rc1350700005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260021#discussion_r1350709099
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayidle/package.nix b/pkgs/by-name/wa/wayidle/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-6wULrwGnXLdrX/THanJThbykKjNKpGukw9dj0jX0/dM=";
> +  };
> +
> +  cargoHash = "sha256-zF2s3XSXnN7jVtv/0axzHiIJd/cb6wMYAOQILXp1U5U=";
> +
> +  meta = with lib; {
> +    description = "Wayidle waits until the Wayland compositors reports being N seconds idle.";

Fixed, thanks.
