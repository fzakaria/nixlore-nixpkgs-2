From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fmtoy: Update, init split-off projects
Date: Sun, 03 Dec 2023 18:55:39 +0000
Message-ID: <246771.rc1413182058@nixpkgs.nixlore.dev>
In-Reply-To: <246771.patch.a585f9402c16@nixpkgs.nixlore.dev>
References: <246771@nixpkgs.nixlore.dev> <246771.patch.a585f9402c16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246771#discussion_r1413182058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fm/fmtoy/package.nix b/pkgs/by-name/fm/fmtoy/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +    updateScript = unstableGitUpdater { };
> +  };
> +
> +  meta = with lib; {
> +    description = "FM synthesiser based on emulated Yamaha YM chips (OPL, OPM and OPN series)";
> +    homepage = "https://github.com/vampirefrog/fmtoy";
> +    # Unclear if gpl3Only or gpl3Plus, assuming the former
> +    # https://github.com/vampirefrog/fmtoy/issues/1

```suggestion
```
as below, if there is no mention of later it is only
