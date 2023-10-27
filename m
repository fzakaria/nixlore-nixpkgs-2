From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elektroid: init at 2.5.2
Date: Fri, 27 Oct 2023 11:44:25 +0000
Message-ID: <260007.rc1374453762@nixpkgs.nixlore.dev>
In-Reply-To: <260007.patch.8fc85a21c9ae@nixpkgs.nixlore.dev>
References: <260007@nixpkgs.nixlore.dev> <260007.patch.8fc85a21c9ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260007#discussion_r1374453762
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/elektroid/default.nix b/pkgs/applications/audio/elektroid/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +let
> +  version = "2.5.2";
> +in
> +stdenv.mkDerivation {
> +  inherit version;
> +
> +  name = "elektroid";

```suggestion
  pname = "elektroid";
```
