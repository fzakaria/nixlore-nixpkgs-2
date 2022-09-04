From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brev-cli: init at 0.6.95
Date: Sun, 04 Sep 2022 00:15:27 +0000
Message-ID: <187744.rc962218452@nixpkgs.nixlore.dev>
In-Reply-To: <187744.rc950871044@nixpkgs.nixlore.dev>
References: <187744@nixpkgs.nixlore.dev> <187744.rc950871044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187744#discussion_r962218452
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/brev-cli/default.nix b/pkgs/development/misc/brev-cli/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "brev-cli";
> +  version = "0.6.95";
> +
> +  src = fetchFromGitHub {
> +    owner = "brevdev";
> +    repo = pname;

Yeah, it is pretty common but it is technically not really correct and can cause issues when pname is updated which is arguable only common in pythonPackages.
