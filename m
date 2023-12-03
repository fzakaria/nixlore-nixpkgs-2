From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fmtoy: Update, init split-off projects
Date: Sun, 03 Dec 2023 18:39:33 +0000
Message-ID: <246771.rc1413179251@nixpkgs.nixlore.dev>
In-Reply-To: <246771.patch.08038ebd5450@nixpkgs.nixlore.dev>
References: <246771@nixpkgs.nixlore.dev> <246771.patch.08038ebd5450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246771#discussion_r1413179251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +  };
> +
> +  meta = with lib; {
> +    description = "VGM file extraction tools";
> +    homepage = "https://github.com/vampirefrog/vgm2x";
> +    # Not clarified of GPL3-Only or GPL3-Plus, assuming the former

```suggestion
```
This is standard procedure
