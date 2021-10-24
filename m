From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Sun, 24 Oct 2021 14:43:45 +0000
Message-ID: <142371.rc735128969@nixpkgs.nixlore.dev>
In-Reply-To: <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev> <142371.patch.3efb07b9cca5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r735128969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/quickemu/default.nix b/pkgs/development/quickemu/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +in
> +
> +stdenv.mkDerivation rec {
> +  version = "2.2.6";
> +  pname = "quickemu";
> +  src = fetchFromGitHub {
> +
> +    owner = "wimpysworld";

```suggestion
  pname = "quickemu";
  version = "2.2.6";

  src = fetchFromGitHub {
    owner = "wimpysworld";
```
