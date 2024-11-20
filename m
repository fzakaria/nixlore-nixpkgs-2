From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misc-gitology: init at unstable-2023-06-22
Date: Wed, 20 Nov 2024 07:57:55 +0000
Message-ID: <252010.rc1849789839@nixpkgs.nixlore.dev>
In-Reply-To: <252010.patch.81909529585a@nixpkgs.nixlore.dev>
References: <252010@nixpkgs.nixlore.dev> <252010.patch.81909529585a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252010#discussion_r1849789839
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/misc-gitology/package.nix b/pkgs/by-name/mi/misc-gitology/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +  perl,
> +  python3,
> +}:
> +stdenv.mkDerivation {
> +  pname = "misc-gitology";
> +  version = "unstable-2024-08-26";

```suggestion
  version = "0-unstable-2024-08-26";
```
(new policy to always start version with a digit)
