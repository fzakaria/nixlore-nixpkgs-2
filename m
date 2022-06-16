From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sokol: init at unstable-2022-06-13
Date: Thu, 16 Jun 2022 01:29:58 +0000
Message-ID: <177670.rc898614260@nixpkgs.nixlore.dev>
In-Reply-To: <177670.patch.d6b6545c9b2f@nixpkgs.nixlore.dev>
References: <177670@nixpkgs.nixlore.dev> <177670.patch.d6b6545c9b2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177670#discussion_r898614260
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sokol/default.nix b/pkgs/development/libraries/sokol/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "sokol";
> +  version = "unstable-2022-06-13";
> +
> +  src = fetchFromGitHub {
> +    owner = "floooh";
> +    repo = "sokol";
> +    rev = "3c7016105f3b7463f0cfc74df8a55642e5448c11";
> +    sha256 = "1dkh65n3r1i97yr6b05prmg1s64yb23275v5p57s5rg9ckldp8bl";

```suggestion
    hash = "sha256-dKHb6GTp5aJPuWWXI4ZYnhgdXs23gGWyPymGPGwxcLY=";
```
When possible, convert the SHA256 hashes to SRI format using the command

`nix hash to-sri sha256:<hash>`

and pasting the result
