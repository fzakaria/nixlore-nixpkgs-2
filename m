From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubber: 1.5.1 -> 1.6.0
Date: Sun, 21 Aug 2022 15:46:39 +0000
Message-ID: <187738.rc950865236@nixpkgs.nixlore.dev>
In-Reply-To: <187738.patch.e8630486595c@nixpkgs.nixlore.dev>
References: <187738@nixpkgs.nixlore.dev> <187738.patch.e8630486595c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187738#discussion_r950865236
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/rubber/default.nix b/pkgs/tools/typesetting/rubber/default.nix
> @@ -1,27 +1,38 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://launchpad.net/rubber/trunk/${version}/+download/${pname}-${version}.tar.gz";
> -    sha256 = "178dmrp0mza5gqjiqgk6dqs0c10s0c517pk6k9pjbam86vf47a1p";
> +  src = fetchFromGitLab {
> +    owner = "latex-rubber";
> +    repo = "rubber";
> +    rev = "${version}";

```suggestion
    rev = version;
```
