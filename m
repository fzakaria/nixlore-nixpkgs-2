From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlfmt: init at 1.0.0
Date: Mon, 05 Jul 2021 18:37:45 +0000
Message-ID: <129250.rc664085651@nixpkgs.nixlore.dev>
In-Reply-To: <129250.patch.ed8502370fc2@nixpkgs.nixlore.dev>
References: <129250@nixpkgs.nixlore.dev> <129250.patch.ed8502370fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129250#discussion_r664085651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlfmt/default.nix b/pkgs/development/beam-modules/erlfmt/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  releaseType = "escript";
> +  name = "erlfmt";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    inherit owner repo;
> +    sha256 = "19apbs9xr4j8qjb3sv9ilknqjw4a7bvp8jvwrjiwvwnxzzm2kjm6";
> +    rev = "v${version}";
> +  };

```suggestion

rebar3Relx rec {
  pname = "erlfmt";
  version = "1.0.0";
  releaseType = "escript";

  src = fetchFromGitHub {
    owner = "WhatsApp";
    repo = "erlfmt";
    sha256 = "19apbs9xr4j8qjb3sv9ilknqjw4a7bvp8jvwrjiwvwnxzzm2kjm6";
    rev = "v${version}";
  };
```
