From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glslViewer: 1.6.8 -> 2.0.5
Date: Wed, 30 Mar 2022 01:23:24 +0000
Message-ID: <164489.rc838031165@nixpkgs.nixlore.dev>
In-Reply-To: <164489.patch.9df2d7a140bb@nixpkgs.nixlore.dev>
References: <164489@nixpkgs.nixlore.dev> <164489.patch.9df2d7a140bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164489#discussion_r838031165
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/glslviewer/default.nix b/pkgs/development/tools/glslviewer/default.nix
> @@ -1,53 +1,41 @@
> [...]
> +      repo = "glslViewer";
> +      fetchSubmodules = true;
> +      rev = version;
> +      sha256 = "sha256-Jrj8WlKrkPpmME50oVcZLQZs0bqbODAYibLJGPF7ock=";
>    };
> -
> -  nativeBuildInputs = [ pkg-config ensureNewerSourcesForZipFilesHook python3Packages.six ];
> +  nativeBuildInputs = [cmake ninja];

```suggestion
  nativeBuildInputs = [ cmake ninja ];
```
