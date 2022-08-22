From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brev-cli: init at 0.6.95
Date: Mon, 22 Aug 2022 11:17:26 +0000
Message-ID: <187744.rc951316060@nixpkgs.nixlore.dev>
In-Reply-To: <187744.rc950871044@nixpkgs.nixlore.dev>
References: <187744@nixpkgs.nixlore.dev> <187744.rc950871044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187744#discussion_r951316060
X-GitHub-Login: dit7ya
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

I am a bit curious about the rationale behind this. Isn't this a pretty common pattern in nixpkgs?
