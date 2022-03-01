From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] precice-config-visualizer: init at unstalbe-2022-02-23
Date: Tue, 01 Mar 2022 17:12:50 +0000
Message-ID: <162218.rc816977449@nixpkgs.nixlore.dev>
In-Reply-To: <162218.patch.2ec6430258fd@nixpkgs.nixlore.dev>
References: <162218@nixpkgs.nixlore.dev> <162218.patch.2ec6430258fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162218#discussion_r816977449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/precice-config-visualizer/default.nix b/pkgs/tools/misc/precice-config-visualizer/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "sha256:0mqzp2qdvbqbxaczlvc9xxxdz6hclraznbmc08ldx11xwy8yknfr";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ lxml pydot ];
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = " A small python tool for visualizing the preCICE xml configuration ";

```suggestion
    description = "Small python tool for visualizing the preCICE xml configuration";
```
