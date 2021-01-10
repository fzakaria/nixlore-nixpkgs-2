From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urn-timer: init at unstable-2017-08-20
Date: Sun, 10 Jan 2021 20:27:20 +0000
Message-ID: <108953.rc554618393@nixpkgs.nixlore.dev>
In-Reply-To: <108953.patch.5dc817a54c22@nixpkgs.nixlore.dev>
References: <108953@nixpkgs.nixlore.dev> <108953.patch.5dc817a54c22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108953#discussion_r554618393
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/urn-timer/default.nix b/pkgs/tools/misc/urn-timer/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    rev = "246a7a642fa7a673166c1bd281585d0fc22e75b2";
> +    sha256 = "0pdf573hgc6qd317fh5275y772q1wpqq81qzgl5gxclz6kh2kczs";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "stop-hardcoding-prefix";
> +      url = "https://github.com/3snowp7im/urn/pull/50.patch";

Please fetch the commits instead of the PR.
