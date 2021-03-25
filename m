From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tex-match: init at 1.2.0
Date: Thu, 25 Mar 2021 20:35:55 +0000
Message-ID: <117545.rc601821512@nixpkgs.nixlore.dev>
In-Reply-To: <117545.r621554114@nixpkgs.nixlore.dev>
References: <117545@nixpkgs.nixlore.dev> <117545.r621554114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117545#discussion_r601821512
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/uwuify/default.nix b/pkgs/tools/text/uwuify/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "uwu";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Daniel-Liu-c0deb0t";
> +    repo = "uwu";
> +    rev = "4322a7cf3dd11842100f3d2be237e0a8a9051040";

rev can also be changed to `"v${version}"`.
