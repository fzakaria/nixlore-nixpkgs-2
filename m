From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] update blink and add related tool sipclients3
Date: Sat, 11 Sep 2021 19:46:34 +0000
Message-ID: <136924.rc706662027@nixpkgs.nixlore.dev>
In-Reply-To: <136924.patch.c52fc3a74da3@nixpkgs.nixlore.dev>
References: <136924@nixpkgs.nixlore.dev> <136924.patch.c52fc3a74da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136924#discussion_r706662027
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/sipclients3/default.nix b/pkgs/tools/networking/sipclients3/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +
> +  pname = "sipclients3";
> +  version = "5.2.2";
> +
> +  src = fetchdarcs {
> +    url = "http://devel.ag-projects.com/repositories/sipclients3";
> +    rev = "${version}";

```suggestion
    rev = version;
```
