From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scaphandre: init at 0.5.0
Date: Sun, 25 Jun 2023 18:58:41 +0000
Message-ID: <238462.rc1241264759@nixpkgs.nixlore.dev>
In-Reply-To: <238462.patch.9656c71cf789@nixpkgs.nixlore.dev>
References: <238462@nixpkgs.nixlore.dev> <238462.patch.9656c71cf789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238462#discussion_r1241264759
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scaphandre/default.nix b/pkgs/servers/scaphandre/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  pname = "scaphandre";
> +  version = "0.5.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hubblo-org";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-cXwgPYTgom4KrL/PH53Fk6ChtALuMYyJ/oTrUKHCrzE=";

```suggestion
    hash = "sha256-cXwgPYTgom4KrL/PH53Fk6ChtALuMYyJ/oTrUKHCrzE=";
```
