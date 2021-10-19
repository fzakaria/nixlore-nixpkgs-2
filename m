From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snis: init at 20211017
Date: Tue, 19 Oct 2021 08:07:17 +0000
Message-ID: <142034.rc731600708@nixpkgs.nixlore.dev>
In-Reply-To: <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
References: <142034@nixpkgs.nixlore.dev> <142034.patch.2c3ee2223917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142034#discussion_r731600708
X-GitHub-Login: sikmir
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
> +  version = "20211017";

```suggestion
  version = "2021-10-17";
```
