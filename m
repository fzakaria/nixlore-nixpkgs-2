From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sat, 26 Jun 2021 17:00:15 +0000
Message-ID: <128015.rc659192600@nixpkgs.nixlore.dev>
In-Reply-To: <128015.patch.2bd08c849a77@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.patch.2bd08c849a77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659192600
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/p4est/default.nix b/pkgs/development/libraries/science/math/p4est/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  pname = "p4est${dbg}";
> +  version = "unstable-2021-06-22";
> +
> +  # fetch an untagged snapshot of the prev3-develop branch
> +  src = fetchFromGitHub {
> +    # url = "https://github.com/cburstedde/p4est.git";

```suggestion
```
