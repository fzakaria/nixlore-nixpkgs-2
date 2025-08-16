From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veyon: init at 4.9.6.1
Date: Sat, 16 Aug 2025 00:21:18 +0000
Message-ID: <259236.rc2280059781@nixpkgs.nixlore.dev>
In-Reply-To: <259236.patch.03dd5ac82a6c@nixpkgs.nixlore.dev>
References: <259236@nixpkgs.nixlore.dev> <259236.patch.03dd5ac82a6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259236#discussion_r2280059781
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veyon/package.nix b/pkgs/by-name/ve/veyon/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ];
> +
> +  # Some executables need to access the other ones
> +  qtWrapperArgs = [ "--prefix PATH : ${placeholder "out"}/bin" ];
> +
> +  meta = {
> +    changelog = "https://github.com/veyon/veyon/releases/tag/v${finalAttrs.version}";
> +    description = "A free and open source software for monitoring and controlling computers across multiple platforms";

```suggestion
    description = "Monitoring and controlling computers across multiple platforms";
```
Not start with the definite or an indefinite article
