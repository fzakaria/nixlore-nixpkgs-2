From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viceroy: init at 0.3.5
Date: Wed, 08 Mar 2023 18:09:36 +0000
Message-ID: <220051.rc1129852778@nixpkgs.nixlore.dev>
In-Reply-To: <220051.patch.3bbcf1fdc94c@nixpkgs.nixlore.dev>
References: <220051@nixpkgs.nixlore.dev> <220051.patch.3bbcf1fdc94c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220051#discussion_r1129852778
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/viceroy/default.nix b/pkgs/development/tools/viceroy/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "viceroy";
> +  version = "0.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "fastly";
> +    repo = pname;

```suggestion
    repo = "viceroy";
```
