From: "zaninime" <zaninime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzone: init at 1.2.9
Date: Mon, 27 Jul 2020 07:55:49 +0000
Message-ID: <93917.rc460710249@nixpkgs.nixlore.dev>
In-Reply-To: <93917.rc460709034@nixpkgs.nixlore.dev>
References: <93917@nixpkgs.nixlore.dev> <93917.rc460709034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93917#discussion_r460710249
X-GitHub-Login: zaninime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/openzone/default.nix b/pkgs/data/themes/openzone/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "openzone";
> +  version = "1.2.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "ducakar";
> +    repo = pname;
> +    rev = "v${version}";

Something has gone wrong with renaming the package. I will fix it in a second.
