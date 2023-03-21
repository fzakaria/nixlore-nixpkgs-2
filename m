From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhdl-ls: init at 0.64.0
Date: Tue, 21 Mar 2023 18:50:49 +0000
Message-ID: <222395.rc1143861558@nixpkgs.nixlore.dev>
In-Reply-To: <222395@nixpkgs.nixlore.dev>
References: <222395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222395#discussion_r1143861558
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vhdl_ls/default.nix b/pkgs/development/tools/language-servers/vhdl_ls/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, stdenv
> +, rustPlatform
> +, fetchCrate
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "vhdl_ls";

```suggestion
  pname = "vhdl-ls";
```

Usually: `package-name_1_2_3`
Any reason not to?
