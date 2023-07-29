From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acpic: init at 1.0.0
Date: Sat, 29 Jul 2023 11:59:41 +0000
Message-ID: <246023.rc1278289853@nixpkgs.nixlore.dev>
In-Reply-To: <246023.patch.a8ef9de943c6@nixpkgs.nixlore.dev>
References: <246023@nixpkgs.nixlore.dev> <246023.patch.a8ef9de943c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246023#discussion_r1278289853
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/acpic/default.nix b/pkgs/applications/misc/acpic/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "acpic";
> +  version = "1.0.0";
> +
> +  src = fetchPypi {
> +    inherit version;
> +    inherit pname;

```suggestion
    inherit pname version;
```

You can inherit multiple attributes at once.
