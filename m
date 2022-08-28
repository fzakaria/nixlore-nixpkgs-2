From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karabiner-elements: init at 14.8.0
Date: Sun, 28 Aug 2022 18:42:44 +0000
Message-ID: <188129.rc956766563@nixpkgs.nixlore.dev>
In-Reply-To: <188129.patch.1f568c8e3f30@nixpkgs.nixlore.dev>
References: <188129@nixpkgs.nixlore.dev> <188129.patch.1f568c8e3f30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188129#discussion_r956766563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/karabiner-elements/default.nix b/pkgs/os-specific/darwin/karabiner-elements/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    cp "$out/Library/Application Support/org.pqrs/Karabiner-Elements/package-version" "$out/Library/Application Support/org.pqrs/Karabiner-Elements/version"
> +  '';
> +
> +  meta = with lib; {
> +    description = ''
> +      Karabiner-Elements is a powerful utility for keyboard customization on macOS Sierra (10.12) or later.
> +    '';

```suggestion
    description = "Karabiner-Elements is a powerful utility for keyboard customization on macOS Sierra (10.12) or later.";
```
