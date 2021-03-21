From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] semantik: Init at 1.2.5
Date: Sun, 21 Mar 2021 16:47:48 +0000
Message-ID: <95818.rc598306640@nixpkgs.nixlore.dev>
In-Reply-To: <95818.patch.0676f719510b@nixpkgs.nixlore.dev>
References: <95818@nixpkgs.nixlore.dev> <95818.patch.0676f719510b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95818#discussion_r598306640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/semantik/default.nix b/pkgs/applications/office/semantik/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +mkDerivation rec {
> +  pname = "semantik";
> +  version = "1.2.5";
> +
> +  src = fetchFromGitLab {
> +    owner = "ita1024";
> +    repo = "semantik";
> +    rev = "semantik-${version}";

```suggestion
    rev = "semantik-${version}";
```
