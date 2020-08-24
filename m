From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdragon: Init at 1.1.1
Date: Mon, 24 Aug 2020 16:39:56 +0000
Message-ID: <95925.rc475748859@nixpkgs.nixlore.dev>
In-Reply-To: <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
References: <95925@nixpkgs.nixlore.dev> <95925.patch.8f729e53bc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95925#discussion_r475748859
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xdragon/default.nix b/pkgs/applications/misc/xdragon/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/dragon $out/bin/xdragon
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple drag-and-drop source/sink for X (called dragon in upstream)";
> +    homepage = "https://github.com/mwh/dragon";
> +    licenses = licenses.gpl3;

```suggestion
    license = licenses.gpl3;
```
```
evaluation aborted with the following error message: 'Failed to evaluate xdragon-1.1.1: «unknown-meta»: has an invalid meta attrset:
        - key 'licenses' is unrecognized; expected one of: 
         ['available', 'badPlatforms', 'branch', 'broken', 'changelog', 'description', 'downloadPage', 'downloadURLRegexp', 'executables', 'homepage', 'hydraPlatforms', 'isBuildPythonPackage', 'isFcitxEngine', 'isGutenprint', 'isIbusEngine', 'knownVulnerabilities', 'license', 'longDescription', 'maintainers', 'name', 'outputsToInstall', 'platforms', 'position', 'priority', 'repositories', 'schedulingPriority', 'tag', 'tests', 'timeout', 'updateWalker', 'version']'
```
