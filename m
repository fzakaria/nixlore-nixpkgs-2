From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pw-volume: init at 0.4.0
Date: Fri, 27 Jan 2023 02:20:01 +0000
Message-ID: <212646.rc1088531235@nixpkgs.nixlore.dev>
In-Reply-To: <212646.patch.79d3cab3adde@nixpkgs.nixlore.dev>
References: <212646@nixpkgs.nixlore.dev> <212646.patch.79d3cab3adde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212646#discussion_r1088531235
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/pw-volume/default.nix b/pkgs/tools/audio/pw-volume/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "smasher164";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-u7Ct9Kfwld/h3b6hUZdfHNuDGE4NA3MwrmgUj4g64lw=";
> +  };
> +
> +  cargoPatches = [ (fetchurl {

```suggestion
  cargoPatches = [ 
    (fetchurl {
```
