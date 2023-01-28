From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:20:18 +0000
Message-ID: <210685.rc1089815962@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089815962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
> @@ -0,0 +1,23 @@
> [...]
> +
> +```ShellSession
> +$ nix-shell -p 'julia-bin.withPackages (p: with p; [ Plots ])'
> +```
> +
> +The list of Julia packages in Nixpkgs is accessible through the
> +compiler passthru attribute set `juliaPackages`, for example
> +`julia-bin.juliaPackages`.

More easily they should appear in nix search and search.nixos.org.
