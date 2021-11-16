From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Tue, 16 Nov 2021 15:19:03 +0000
Message-ID: <142034.rc750380250@nixpkgs.nixlore.dev>
In-Reply-To: <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev> <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#discussion_r750380250
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/snis/default.nix b/pkgs/games/snis/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +, sox
> +, libopus
> +, openscad
> +}:
> +
> +stdenv.mkDerivation {
> +  pname = "snis_launcher";
> +  version = "2021-10-17";

```suggestion
  version = "unstable-2021-10-17";
```
