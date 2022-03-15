From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-tour: refactor, add desktop entry, 0.0.1 -> unstable-2022-01-03
Date: Tue, 15 Mar 2022 16:17:56 +0000
Message-ID: <163575.rc827167032@nixpkgs.nixlore.dev>
In-Reply-To: <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
References: <163575@nixpkgs.nixlore.dev> <163575.patch.1b9bb6909a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163575#discussion_r827167032
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nix-tour/default.nix b/pkgs/applications/misc/nix-tour/default.nix
> @@ -1,34 +1,46 @@
> [...]
> +  desktopItems = [
> +    (makeDesktopItem {
> +      name = pname;
> +      desktopName = "Tour of Nix";
> +      genericName = "Tour of Nix";
> +      comment = "Interactive programming guide dedicated to the nix programming language";
> +      categories = "Development;Education;ComputerScience;Documentation;";
> +      exec = "$out/bin/${pname}";

```suggestion
      exec = "$out/bin/nix-tour";
```
