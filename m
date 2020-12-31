From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-schema-for-humans: init at 0.27.0
Date: Thu, 31 Dec 2020 19:26:32 +0000
Message-ID: <108071.rc550670957@nixpkgs.nixlore.dev>
In-Reply-To: <108071.patch.50ca640f4498@nixpkgs.nixlore.dev>
References: <108071@nixpkgs.nixlore.dev> <108071.patch.50ca640f4498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108071#discussion_r550670957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.27.0";
> +  src = fetchFromGitHub {
> +    owner = "coveooss";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1r40i192z6aasil5vsgcgp5yvx392dhhqnfc2qxbxvpja6l3p6p2";
> +  };
> +  patches = [ (fetchurl {

```suggestion
  };

  patches = [ (fetchurl {
```
