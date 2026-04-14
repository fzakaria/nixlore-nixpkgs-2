From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xu4: init at 1.4.3
Date: Tue, 14 Apr 2026 14:40:05 +0000
Message-ID: <181866.rc3080277834@nixpkgs.nixlore.dev>
In-Reply-To: <181866.patch.23b26704cef8@nixpkgs.nixlore.dev>
References: <181866@nixpkgs.nixlore.dev> <181866.patch.23b26704cef8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181866#discussion_r3080277834
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faun/package.nix b/pkgs/by-name/fa/faun/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "faun";
> +  version = "0.2.3";
> +
> +  src = fetchFromCodeberg {
> +    owner = "WickedSmoke";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
