From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rubyfmt: init at 0.8.1
Date: Sat, 06 May 2023 20:18:38 +0000
Message-ID: <215651.rc1186741877@nixpkgs.nixlore.dev>
In-Reply-To: <215651.patch.42fddd0710fa@nixpkgs.nixlore.dev>
References: <215651@nixpkgs.nixlore.dev> <215651.patch.42fddd0710fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215651#discussion_r1186741877
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rubyfmt/default.nix b/pkgs/development/tools/rubyfmt/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rubyfmt";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "fables-tales";
> +    repo = pname;

```suggestion
    repo = "rubyfmt";
```
