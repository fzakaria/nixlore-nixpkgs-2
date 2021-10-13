From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Wed, 13 Oct 2021 15:45:23 +0000
Message-ID: <141480.rc728206120@nixpkgs.nixlore.dev>
In-Reply-To: <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r728206120
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    buildInputs = [ ];
> +    dontUnpack = true;
> +    inherit jre;
> +
> +    meta = {
> +        homepage = "https://www.nzyme.org/";
> +        description = "A program to detect attacks against wireless networks";
> +        license = stdenv.lib.licenses.sspl;

```suggestion
        license = lib.licenses.sspl;
```
