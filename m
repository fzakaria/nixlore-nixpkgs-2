From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttags: init at 0.3.0
Date: Fri, 13 Oct 2023 15:59:18 +0000
Message-ID: <260722.rc1358449881@nixpkgs.nixlore.dev>
In-Reply-To: <260722.patch.372b3c4d8be2@nixpkgs.nixlore.dev>
References: <260722@nixpkgs.nixlore.dev> <260722.patch.372b3c4d8be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260722#discussion_r1358449881
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ttags/default.nix b/pkgs/development/tools/misc/ttags/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +rustPlatform.buildRustPackage {
> +  pname = "ttags";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "npezza93";
> +    repo = "ttags";
> +    rev = "b8ced4cc71bbf27f514f0084b58e1808a0ea4164";

Since the git tag exists, you could you `rev = version;` here instead of the commit hash
