From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ciscoPacketTracer8: 8.2.0 -> 8.2.1, refactor
Date: Fri, 12 May 2023 12:56:41 +0000
Message-ID: <231195.rc1192334556@nixpkgs.nixlore.dev>
In-Reply-To: <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
References: <231195@nixpkgs.nixlore.dev> <231195.patch.575d8becd428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231195#discussion_r1192334556
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/8.nix b/pkgs/applications/networking/cisco-packet-tracer/8.nix
> @@ -21,106 +22,96 @@
> [...]
> +      inherit version;
> +      src = requireFile {
> +        name = "CiscoPacketTracer_${builtins.replaceStrings ["."] [""] version}_Ubuntu_64bit.deb";
> +        sha256 = hashes.${version};
> +        url = "https://www.netacad.com";
> +      };
> +    });
> +    inherit hashes;

```suggestion
```
