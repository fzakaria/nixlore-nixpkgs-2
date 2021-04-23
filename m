From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hunter: init at 1.3.5
Date: Fri, 23 Apr 2021 05:03:06 +0000
Message-ID: <120084.rc618939215@nixpkgs.nixlore.dev>
In-Reply-To: <120084.rc618906236@nixpkgs.nixlore.dev>
References: <120084@nixpkgs.nixlore.dev> <120084.rc618906236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120084#discussion_r618939215
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hunter/default.nix b/pkgs/applications/misc/hunter/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "hunter";
> +  version = "1.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "06kellyjac";
> +    repo = "hunter";
> +    rev = "2484f0db580bed1972fd5000e1e949a4082d2f01";

Reverting the commit to the original version means I have to add a rust overlay. The program only worked with nightly rust before.

Do you still want me to do that?
