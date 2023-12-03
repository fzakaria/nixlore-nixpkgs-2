From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fmtoy: Update, init split-off projects
Date: Sun, 03 Dec 2023 18:41:02 +0000
Message-ID: <246771.rc1413179563@nixpkgs.nixlore.dev>
In-Reply-To: <246771.patch.31dfe8bca047@nixpkgs.nixlore.dev>
References: <246771@nixpkgs.nixlore.dev> <246771.patch.31dfe8bca047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246771#discussion_r1413179563
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfmvoice/package.nix b/pkgs/by-name/li/libfmvoice/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  passthru = {
> +    updateScript = unstableGitUpdater { };
> +  };
> +
> +  meta = with lib; {
> +    description = "C library for loading, saving and converting FM sound chip voice files in various formats";
> +    homepage = "https://github.com/vampirefrog/libfmvoice";
> +    # Not clarified if GPL3-Only or GPL3-Plus, assuming the former

```suggestion
```
see below
