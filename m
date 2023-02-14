From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4: provide better version information
Date: Tue, 14 Feb 2023 21:38:42 +0000
Message-ID: <215829.rc1106408340@nixpkgs.nixlore.dev>
In-Reply-To: <215829.patch.f37c9c60d2c8@nixpkgs.nixlore.dev>
References: <215829@nixpkgs.nixlore.dev> <215829.patch.f37c9c60d2c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215829#discussion_r1106408340
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/default.nix b/pkgs/development/tools/godot/4/default.nix
> @@ -86,6 +87,33 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # Usually the version status is set to "stable". However, for betas and rcs,
> +  # this is set to "beta"/"rc" plus the number of the beta/rc release.
> +  #
> +  # Once Godot 4 is released, this no longer has to be specified manually.
> +  #
> +  # See also 'godot/methods.py', and 'status' in
> +  # https://docs.godotengine.org/en/latest/classes/class_engine.html#class-engine-method-get-version-info

When I first read this comment, I thought that the link would give me information about `godot/methods.py`. Additionally, [there shouldn’t be a comma before the word “and” because the list only has two items and you aren’t introducing an independent clause](https://www.grammarly.com/blog/comma-before-and/). To make this comment more clear, I would change it to:

```nix
# See also 'methods.py' in the Godot repo and 'status' in
# https://docs.godotengine.org/en/latest/classes/class_engine.html#class-engine-method-get-version-info
```
