From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 11:59:35 +0000
Message-ID: <177578.rc899005904@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1008927507@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1008927507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899005904
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/headless.nix b/pkgs/development/tools/godot/mono/headless.nix
> @@ -0,0 +1,21 @@
> [...]
> +    buildDescription = "mono headless build";
> +  };
> +
> +  builtGodotBinNamePattern = "godot_server.*";
> +
> +  installSteps = lib.remove "installShortcutStep" base.installSteps;
> +
> +  meta = let bm = base.meta; in bm // {

```suggestion
  meta = base.meta // {
```
