From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.30.0 -> 1.31.0
Date: Sat, 09 Jul 2022 15:20:06 +0000
Message-ID: <180843.rc917278723@nixpkgs.nixlore.dev>
In-Reply-To: <180843.rc917259949@nixpkgs.nixlore.dev>
References: <180843@nixpkgs.nixlore.dev> <180843.rc917259949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180843#discussion_r917278723
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
> @@ -591,6 +597,13 @@
>    "json-schema-for-humans": [
>      "poetry-core"
>    ],
> +  "jsonschema": [
> +    { "buildSystem": "hatchling", "from": "4.6.0" },
> +    { "buildSystem": "hatch-vcs", "from": "4.6.0" }

Nope, they are both required from 4.6.0 onwards.
