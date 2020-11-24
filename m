From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qucs-s: init at 0.0.22
Date: Tue, 24 Nov 2020 10:03:29 +0000
Message-ID: <104756.rc529388581@nixpkgs.nixlore.dev>
In-Reply-To: <104756.patch.880974a84d4e@nixpkgs.nixlore.dev>
References: <104756@nixpkgs.nixlore.dev> <104756.patch.880974a84d4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104756#discussion_r529388581
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  version = "0.0.22";
> +  pname = "qucs-s";
> +
> +  src = fetchFromGitHub {
> +    owner = "ra3xdh";
> +    repo = "qucs_s";
> +    rev = "${version}";

```suggestion
    rev = version;
```
