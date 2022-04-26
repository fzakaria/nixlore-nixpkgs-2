From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abra: init at 0.4.1-alpha
Date: Tue, 26 Apr 2022 09:19:07 +0000
Message-ID: <170381.rc858486213@nixpkgs.nixlore.dev>
In-Reply-To: <170381.patch.4c30f096386e@nixpkgs.nixlore.dev>
References: <170381@nixpkgs.nixlore.dev> <170381.patch.4c30f096386e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170381#discussion_r858486213
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/coop-cloud/abra.nix b/pkgs/applications/networking/cluster/coop-cloud/abra.nix
> @@ -0,0 +1,26 @@
> [...]
> +buildGoModule rec {
> +  pname = "abra";
> +  version = "0.4.1-alpha";
> +  src = fetchFromGitea {
> +    domain = "git.coopcloud.tech";
> +    owner = "coop-cloud";
> +    repo = "abra";
> +    rev = "4ba15df9b702fdeec4cc2089a826da7ef69fd711";

`rev = "refs/tags/${version}";` maybe?
