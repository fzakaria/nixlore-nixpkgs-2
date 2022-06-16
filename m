From: "90-008" <90-008@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] godot3: refactor, rename from godot, and add mono builds
Date: Thu, 16 Jun 2022 12:05:39 +0000
Message-ID: <177578.rc899010294@nixpkgs.nixlore.dev>
In-Reply-To: <177578.r1008927507@nixpkgs.nixlore.dev>
References: <177578@nixpkgs.nixlore.dev> <177578.r1008927507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177578#discussion_r899010294
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/mono/glue.nix b/pkgs/development/tools/godot/mono/glue.nix
> @@ -0,0 +1,36 @@
> +{ godot, lib, mono }:
> +
> +godot.overrideAttrs (self: base: {
> +  pname = "godot-mono-glue";
> +
> +  passthru = let bp = base.passthru; in bp // {

```suggestion
  passthru = base.passthru // {
```
