From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 30 Jan 2023 09:32:00 +0000
Message-ID: <210685.rc1090369866@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1089815962@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1089815962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1090369866
X-GitHub-Login: fedeinthemix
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

How do those tools match searches?
