From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Source Sans Por font package renamed font breaking all referenes to it
Date: Thu, 03 Feb 2022 10:02:30 +0000
Message-ID: <157972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157972
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `Source Sans Pro` font as installed by the `source-sans-pro` package, is now called `Source Sans 3`. This breaks all references to the font in documents, but also in web pages, etc. The font 

### Steps To Reproduce

Open this webpage: https://github.com/arximboldi/immer
The logo uses the Source Sans Pro font and it should look correct when the `source-sans-pro` package is installed. Instead, it shows an alternative font with serif.

### Expected behavior
The font should be called `Source Sans Pro` and not `Source Sans Pro 3`, keeping all references. If this was not desirable (because the font is just too different) then a package should be provided to install the old version with the old name.

### Notify maintainers

@ttuegel

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335665.0f316e4d72d, nixos-18.03-18.03.133402.cb0e20d6db9, nixos-18.09-18.09.2574.a7e559a5504, nixos-19.03-19.03.173691.34c7eb7545d, nixos-19.09-19.09.2522.75f4ba05c63, nixos-20.03-20.03.3330.1db42b7fe38, nixos-20.09-20.09.4407.1c1f5649bb9, nixos-unstable-22.05pre350017.efeefb2af14"`
 - channels(raskolnikov): `"nixgl, nixpkgs-22.05pre335173.56cbe42f166"`
 - nixpkgs: `/home/raskolnikov/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157972
