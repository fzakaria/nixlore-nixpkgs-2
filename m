From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fiche: init at version 0.9.1
Date: Fri, 23 Oct 2020 15:00:29 +0000
Message-ID: <101469.rc510945561@nixpkgs.nixlore.dev>
In-Reply-To: <101469.patch.90c318246727@nixpkgs.nixlore.dev>
References: <101469@nixpkgs.nixlore.dev> <101469.patch.90c318246727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101469#discussion_r510945561
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fiche/default.nix b/pkgs/servers/fiche/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    mv fiche $out/bin
> +    '';
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Command line pastebin for sharing terminal output.";

```suggestion
    description = "Command line pastebin for sharing terminal output";
```
