From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tlsclient: init at 1.5, pam_dp9ik: init at 1.5
Date: Thu, 06 Jul 2023 12:47:36 +0000
Message-ID: <240960.rc1254388146@nixpkgs.nixlore.dev>
In-Reply-To: <240960.patch.17b5dc870598@nixpkgs.nixlore.dev>
References: <240960@nixpkgs.nixlore.dev> <240960.patch.17b5dc870598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240960#discussion_r1254388146
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/tlsclient/default.nix b/pkgs/tools/admin/tlsclient/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tlsclient";
> +  version = "1.4";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~moody";
> +    repo = "tlsclient";
> +    rev = "v1.4";

```suggestion
    rev = "v${version}";
```
