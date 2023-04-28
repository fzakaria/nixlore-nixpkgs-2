From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libmongocrypt: init, n8n: update
Date: Fri, 28 Apr 2023 19:26:02 +0000
Message-ID: <228753.rc1180745675@nixpkgs.nixlore.dev>
In-Reply-To: <228753.patch.88ae8974f11b@nixpkgs.nixlore.dev>
References: <228753@nixpkgs.nixlore.dev> <228753.patch.88ae8974f11b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228753#discussion_r1180745675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmongocrypt/default.nix b/pkgs/development/libraries/libmongocrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    owner = "mongodb";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-I4KG2BHAovin9EaF8lNzJzucARvi0Qptz5Y9gTt3WkE=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {

```suggestion
    # fix cmake file
    (fetchpatch {
```
