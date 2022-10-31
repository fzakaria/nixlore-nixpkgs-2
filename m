From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sitelen-seli-kiwen: init at unstable-2022-06-28
Date: Mon, 31 Oct 2022 20:01:01 +0000
Message-ID: <194818.rc1009813954@nixpkgs.nixlore.dev>
In-Reply-To: <194818.patch.9bebad4487fb@nixpkgs.nixlore.dev>
References: <194818@nixpkgs.nixlore.dev> <194818.patch.9bebad4487fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194818#discussion_r1009813954
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sitelen-seli-kiwen/default.nix b/pkgs/data/fonts/sitelen-seli-kiwen/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +let
> +  pname = "sitelen-seli-kiwen";
> +  version = "unstable-2022-06-28";
> +  rev = "69132c99873894746c9710707aaeb2cea2609709";
> +in
> +fetchzip {
> +  name = "${pname}-${version}";
> +  url = "https://raw.githubusercontent.com/kreativekorp/${pname}/${rev}/sitelenselikiwen.zip";

```suggestion
let
  rev = "69132c99873894746c9710707aaeb2cea2609709";
in
fetchzip {
  pname = "sitelen-seli-kiwen";
  version = "unstable-2022-06-28";

  url = "https://raw.githubusercontent.com/kreativekorp/${pname}/${rev}/sitelenselikiwen.zip";
```
