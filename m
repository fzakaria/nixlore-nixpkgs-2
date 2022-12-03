From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.puffer: init at unstable-2021-05-21
Date: Sat, 03 Dec 2022 09:11:32 +0000
Message-ID: <164764.rc1038753150@nixpkgs.nixlore.dev>
In-Reply-To: <164764.patch.597cf04d2ec7@nixpkgs.nixlore.dev>
References: <164764@nixpkgs.nixlore.dev> <164764.patch.597cf04d2ec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164764#discussion_r1038753150
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/puffer.nix b/pkgs/shells/fish/plugins/puffer.nix
> @@ -0,0 +1,20 @@
> [...]
> +buildFishPlugin rec {
> +  pname = "puffer";
> +  version = "unstable-2021-05-21";
> +
> +  src = fetchFromGitHub {
> +    owner = "nickeb96";
> +    repo = "puffer-fish";
> +    rev = "df333fff5130ef8bf153c9bafbf0661534f81d9c";

nit (upstream has updated)
```suggestion
  version = "unstable-2022-10-07";

  src = fetchFromGitHub {
    owner = "nickeb96";
    repo = "puffer-fish";
    rev = "fd0a9c95da59512beffddb3df95e64221f894631";
```
