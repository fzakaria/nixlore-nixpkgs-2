From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 1.0.0 -> 1.1.0
Date: Sat, 15 Apr 2023 21:25:00 +0000
Message-ID: <226265.rc1167639526@nixpkgs.nixlore.dev>
In-Reply-To: <226265.patch.87cbf1b7573d@nixpkgs.nixlore.dev>
References: <226265@nixpkgs.nixlore.dev> <226265.patch.87cbf1b7573d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226265#discussion_r1167639526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/default.nix b/pkgs/development/tools/build-managers/meson/default.nix
> @@ -72,13 +72,6 @@ python3.pkgs.buildPythonApplication rec {
>          "docs/yaml/objects/dep.yaml"

While touching Meson, we might also want to drop this patch since it is unmerged and adds a new feature to Meson, which might be confusing. The [issue this was added for](https://github.com/NixOS/nixpkgs/pull/171069#issuecomment-1209504841) was fixed in Bubblewrap: https://github.com/containers/bubblewrap/commit/d8b4221d540116cf927ecc44018cd6d2f2d0dd01
