From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: init at 0.0.8
Date: Fri, 02 Jun 2023 19:14:11 +0000
Message-ID: <235272.rc1214731921@nixpkgs.nixlore.dev>
In-Reply-To: <235272.patch.3cf373b29965@nixpkgs.nixlore.dev>
References: <235272@nixpkgs.nixlore.dev> <235272.patch.3cf373b29965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235272#discussion_r1214731921
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/comodoro/default.nix b/pkgs/applications/misc/comodoro/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "comodoro";
> +  version = "0.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "soywod";
> +    repo = pname;

```suggestion
    repo = "comodoro";
```
