From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lha: init at 2021-01-07
Date: Tue, 20 Jul 2021 22:01:54 +0000
Message-ID: <130848.rc673523119@nixpkgs.nixlore.dev>
In-Reply-To: <130848.patch.c4508944773a@nixpkgs.nixlore.dev>
References: <130848@nixpkgs.nixlore.dev> <130848.patch.c4508944773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130848#discussion_r673523119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/lha/default.nix b/pkgs/tools/archivers/lha/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  name = "lha-1.14i";
> +
> +  src = fetchFromGitHub {
> +    owner = "jca02266";
> +    repo = "lha";
> +    rev = "03475355bc6311f7f816ea9a88fb34a0029d975b";

I don't think the program is versioned very well. We should use the unstable-XXXX-XX-XX format instead.
