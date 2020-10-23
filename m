From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtss: init at 0.6.1
Date: Fri, 23 Oct 2020 00:13:44 +0000
Message-ID: <101431.rc510528304@nixpkgs.nixlore.dev>
In-Reply-To: <101431.patch.4004ed98f500@nixpkgs.nixlore.dev>
References: <101431@nixpkgs.nixlore.dev> <101431.patch.4004ed98f500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101431#discussion_r510528304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/rtss/default.nix b/pkgs/development/tools/misc/rtss/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +
> +  doCheck = false;
> +
> +  cargoSha256 = "1wb86mck9md7h2iz0d2gyw7d2in8dk8hsixysiw7rp4i8ykv3w9x";
> +
> +  meta = with stdenv.lib; {
> +    description = "Annotate output with relative durations between lines.";
> +    license = licenses.mit;

```suggestion
    description = "Annotate output with relative durations between lines";
    homepage = "https://github.com/Freaky/rtss";
    license = licenses.mit;
```
