From: "Parasrah" <Parasrah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-task: init at 2.8.1
Date: Sat, 25 Jul 2020 17:48:09 +0000
Message-ID: <93619.rc460427904@nixpkgs.nixlore.dev>
In-Reply-To: <93619.rc460371498@nixpkgs.nixlore.dev>
References: <93619@nixpkgs.nixlore.dev> <93619.rc460371498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93619#discussion_r460427904
X-GitHub-Login: Parasrah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  owner =
> +    "go-task";
> +
> +  repo =
> +    "task";
> +
> +in
> +buildGoPackage rec {

Ahh so it was supposed to be `subPackages = [ "cmd/task" ];`. Sorry I don't have much experience with golang, I probably should have chosen something more familiar for my first contribution
