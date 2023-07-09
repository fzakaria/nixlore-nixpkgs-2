From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bulk updates
Date: Sun, 09 Jul 2023 23:51:38 +0000
Message-ID: <242545.rc1257570541@nixpkgs.nixlore.dev>
In-Reply-To: <242545.patch.ce0ec809ec9e@nixpkgs.nixlore.dev>
References: <242545@nixpkgs.nixlore.dev> <242545.patch.ce0ec809ec9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242545#discussion_r1257570541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
> @@ -1,37 +1,42 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "vnotex";
> -    repo = pname;
> +    repo = "vnote";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-A0OJzhvHP+muPI8N23zD4RTiyK0m3JGr/3uJ0Tqz97c=";
>      fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    hash = "sha256-A0OJzhvHP+muPI8N23zD4RTiyK0m3JGr/3uJ0Tqz97c=";
```
submodules change the hash, so it usually goes last
