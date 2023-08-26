From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feat: add aspect-cli 5.5.4 derivation
Date: Sat, 26 Aug 2023 09:18:30 +0000
Message-ID: <251557.rc1306387151@nixpkgs.nixlore.dev>
In-Reply-To: <251557.patch.bc6cfc54e69e@nixpkgs.nixlore.dev>
References: <251557@nixpkgs.nixlore.dev> <251557.patch.bc6cfc54e69e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251557#discussion_r1306387151
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/aspect-cli/default.nix b/pkgs/development/tools/aspect-cli/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp $src $out/bin/bazel
> +    chmod +x $out/bin/bazel
> +  '';
> +
> +  meta = with lib; {
> +    description = "Drop-in replacement for the bazel CLI that comes with Bazel.";

```suggestion
    description = "Drop-in replacement for the bazel CLI that comes with Bazel";
```
