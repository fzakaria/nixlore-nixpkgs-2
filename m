From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastjsonschema: fix Darwin build
Date: Fri, 13 May 2022 16:22:49 +0000
Message-ID: <172865.rc872577461@nixpkgs.nixlore.dev>
In-Reply-To: <172865.rc872462290@nixpkgs.nixlore.dev>
References: <172865@nixpkgs.nixlore.dev> <172865.rc872462290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172865#discussion_r872577461
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastjsonschema/default.nix b/pkgs/development/python-modules/fastjsonschema/default.nix
> @@ -31,6 +31,8 @@ buildPythonPackage rec {
>      # these tests require network access
>      "remote ref"
>      "definitions"
> +  ] ++ lib.optionals stdenv.isDarwin [

👍 ✔️ 
Mentally realized that before commit but forgot to add it.
