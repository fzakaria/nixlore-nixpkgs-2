From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hddfancontrol: init at 1.5.1 (plus nixos module)
Date: Mon, 26 Jun 2023 10:01:10 +0000
Message-ID: <239801.rc1241940094@nixpkgs.nixlore.dev>
In-Reply-To: <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
References: <239801@nixpkgs.nixlore.dev> <239801.patch.8deb8a1fcf0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239801#discussion_r1241940094
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/hddfancontrol/default.nix b/pkgs/tools/system/hddfancontrol/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +with { inherit (pythonPackages) buildPythonPackage; };
> +
> +buildPythonPackage rec {
> +  pname = "hddfancontrol";
> +  version = "1.5.0";
> +
> +  patches = [
> +    (fetchpatch {

Please specify why this patch is needed using `name` or a comment.
