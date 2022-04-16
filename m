From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calcoo: init at 2.1.0
Date: Sat, 16 Apr 2022 22:49:17 +0000
Message-ID: <168978.rc851679070@nixpkgs.nixlore.dev>
In-Reply-To: <168978.patch.db1cef7220ef@nixpkgs.nixlore.dev>
References: <168978@nixpkgs.nixlore.dev> <168978.patch.db1cef7220ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168978#discussion_r851679070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calcoo/default.nix b/pkgs/applications/misc/calcoo/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "calcoo";
> +  version = "2.1.0";
> +
> +  src = fetchzip {
> +    name = pname + "-" + version;

```suggestion
```
Isn't this close to the default? If so we shouldn't repeat it.
