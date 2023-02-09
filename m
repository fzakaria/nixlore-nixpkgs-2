From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] structorizer: init at 3.32-11
Date: Thu, 09 Feb 2023 22:35:12 +0000
Message-ID: <215170.rc1102093668@nixpkgs.nixlore.dev>
In-Reply-To: <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
References: <215170@nixpkgs.nixlore.dev> <215170.patch.fe5d8a3fb7fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215170#discussion_r1102093668
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/structorizer/default.nix b/pkgs/applications/graphics/structorizer/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +             <comment xml:lang="en">Nassi-Shneiderman diagram</comment>
> +             <comment xml:lang="de">Nassi-Shneiderman-Diagramm</comment>
> +             ...
> +             <magic priority="50">
> +                    <match type="string" value='xmlns:nsd="https://structorizer.fisch.lu"'/>
> +             </magic>
> +             <glob pattern="*.nsd"/>
> +             <desktop:can-edit-with>Structorizer.desktop</desktop:can-edit-with>

```suggestion
```
update-mime-database didn't like this. The association is done in the desktop file anyways. In the mime tutorial, It says:
> Note that the above is just an example; the desktop entry specification does not currently define this element. 

So i think it's fine to just remove this.
