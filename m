From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-when-merged: init at 1.2.0
Date: Wed, 16 Dec 2020 09:37:54 +0000
Message-ID: <107012.rc544149376@nixpkgs.nixlore.dev>
In-Reply-To: <107012.patch.ffcc723c731d@nixpkgs.nixlore.dev>
References: <107012@nixpkgs.nixlore.dev> <107012.patch.ffcc723c731d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107012#discussion_r544149376
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix b/pkgs/applications/version-management/git-and-tools/git-when-merged/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "git-when-merged";
> +  version = "1.2.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "mhagger";
> +    repo = "${pname}";
> +    rev = "refs/tags/v${version}";

maybe
```suggestion
    rev = version;
```
