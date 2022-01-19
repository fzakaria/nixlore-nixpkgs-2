From: "elizagamedev" <elizagamedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inklecate: switch to source release
Date: Wed, 19 Jan 2022 01:49:00 +0000
Message-ID: <154991.rc787287356@nixpkgs.nixlore.dev>
In-Reply-To: <154991.rc787033613@nixpkgs.nixlore.dev>
References: <154991@nixpkgs.nixlore.dev> <154991.rc787033613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154991#discussion_r787287356
X-GitHub-Login: elizagamedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inklecate/default.nix b/pkgs/development/compilers/inklecate/default.nix
> @@ -1,54 +1,42 @@
> [...]
> -    license         = licenses.mit;
> -    platforms       = platforms.unix;
> -    maintainers     = with maintainers; [ shreerammodi ];
> +    '';
> +    homepage = "https://www.inklestudios.com/ink/";
> +    downloadPage = "https://github.com/inkle/ink/";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

It seems to me like that ought to be possible, since it's just the one dependency that seems to differ from platform to platform. But should we go ahead and merge this PR in the meantime with the suggested change? The official binary releases of inklecate don't target x64, so I don't think there would be any regressions from it.
