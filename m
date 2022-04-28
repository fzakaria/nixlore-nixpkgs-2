From: "akshaymankar" <akshaymankar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abra: init at 0.4.1-alpha
Date: Thu, 28 Apr 2022 19:39:09 +0000
Message-ID: <170381.rc861251817@nixpkgs.nixlore.dev>
In-Reply-To: <170381.rc858486213@nixpkgs.nixlore.dev>
References: <170381@nixpkgs.nixlore.dev> <170381.rc858486213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170381#discussion_r861251817
X-GitHub-Login: akshaymankar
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

Alright, I removed it. For some reason this particular gitea instance returns internal server error for `"refs/tags/${version}"`, but works for just `"${version}"`. I will raise this with the maintainers, but in the meanwhile maybe this is ok?
