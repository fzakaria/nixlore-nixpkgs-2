From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanjidraw: init at 0.2.3
Date: Sun, 04 Jul 2021 01:16:23 +0000
Message-ID: <128922.rc663429739@nixpkgs.nixlore.dev>
In-Reply-To: <128922.patch.f985121df697@nixpkgs.nixlore.dev>
References: <128922@nixpkgs.nixlore.dev> <128922.patch.f985121df697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128922#discussion_r663429739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kanjidraw/default.nix b/pkgs/applications/misc/kanjidraw/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    '';
> +    homepage = "https://github.com/obfusk/kanjidraw";
> +    license = with licenses; [
> +      agpl3Plus     # code
> +      cc-by-sa-30   # data.json
> +    ];
> +    maintainers = [ maintainers.obfusk ];
> +    platforms = platforms.unix;

```suggestion
```
platforms for buildPythonApplication are smaller than unix.
