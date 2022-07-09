From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry2nix: 1.30.0 -> 1.31.0
Date: Sat, 09 Jul 2022 12:02:30 +0000
Message-ID: <180843.rc917259949@nixpkgs.nixlore.dev>
In-Reply-To: <180843.patch.076be1052437@nixpkgs.nixlore.dev>
References: <180843@nixpkgs.nixlore.dev> <180843.patch.076be1052437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180843#discussion_r917259949
X-GitHub-Login: viraptor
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

Is one of those supposed to be `until`?
