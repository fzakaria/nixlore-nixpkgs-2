From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: init at 0.6.0
Date: Sat, 11 Sep 2021 03:18:17 +0000
Message-ID: <137315.rc706549897@nixpkgs.nixlore.dev>
In-Reply-To: <137315.patch.3935d8a9d249@nixpkgs.nixlore.dev>
References: <137315@nixpkgs.nixlore.dev> <137315.patch.3935d8a9d249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137315#discussion_r706549897
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/airshipper/default.nix b/pkgs/games/airshipper/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  copyDesktopItems,
> +  makeDesktopItem,
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "airshipper";
> +  version = "0.6.0";
> +
> +    src = fetchFromGitLab {

```suggestion
  src = fetchFromGitLab {
```
