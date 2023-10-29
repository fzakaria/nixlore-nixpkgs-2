From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trinitycore_{335,434,rolling}: init
Date: Sun, 29 Oct 2023 13:41:35 +0000
Message-ID: <247779.rc1375440126@nixpkgs.nixlore.dev>
In-Reply-To: <247779.patch.9c18ffcd837e@nixpkgs.nixlore.dev>
References: <247779@nixpkgs.nixlore.dev> <247779.patch.9c18ffcd837e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247779#discussion_r1375440126
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/trinitycore/generic.nix b/pkgs/servers/trinitycore/generic.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +  postInstall = ''
> +    cp -Rv ../sql $out/sql
> +  '';
> +
> +  meta = with lib; {
> +    description = "TrinityCore Open Source MMO Framework";
> +    homepage = "https://www.trinitycore.org";

```suggestion
    downloadPage = "https://github.com/TrinityCore/TrinityCore";
    homepage = "https://www.trinitycore.org";
```

Although neither is not correct for the Cataclysm Preservation Project.
