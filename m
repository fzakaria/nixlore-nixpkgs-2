From: "oppiliappan" <oppiliappan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pista: init at v0.1.5
Date: Mon, 12 Apr 2021 02:59:44 +0000
Message-ID: <118914.rc611299788@nixpkgs.nixlore.dev>
In-Reply-To: <118914.rc611276821@nixpkgs.nixlore.dev>
References: <118914@nixpkgs.nixlore.dev> <118914.rc611276821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118914#discussion_r611299788
X-GitHub-Login: oppiliappan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pista/default.nix b/pkgs/tools/misc/pista/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  pname = "pista";
> +  version = "0.1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "NerdyPepper";
> +    repo = "pista";
> +    rev = "v${version}";
> +    sha256 = "1nrqgl5r5ja95g5xhfvkvfz72g318pqc7yj4fwl6xnad19smvms0";

Seems to break the build. Setting `fetchSubmodules` to `true` works though. Not sure how the build succeeded previously.
