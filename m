From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_10: rewrite
Date: Mon, 16 Nov 2020 12:50:58 +0000
Message-ID: <103783.c727958396@nixpkgs.nixlore.dev>
In-Reply-To: <103783@nixpkgs.nixlore.dev>
References: <103783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103783#issuecomment-727958396
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I was fuzzy. Fixed now.

On Nov 16 2020, at 1:09 pm, Michael Raskin <notifications@github.com> wrote:
>
>
> @7c6f434c commented on this pull request.
> In pkgs/development/compilers/julia/1.0.nix (https://github.com/NixOS/nixpkgs/pull/103783#discussion_r524134052):
>
> > + ln -sv $lib $out/lib/julia/$(basename $lib)
> + fi
> + done
> + '';
> +
> + passthru = {
> + inherit majorVersion minorVersion maintenanceVersion;
> + site = "share/julia/site/v${majorVersion}.${minorVersion}";
> + };
> +
> + meta = {
> + description = "High-level performance-oriented dynamical language for technical computing";
> + homepage = "https://julialang.org/";
> + license = stdenv.lib.licenses.mit;
> + maintainers = with stdenv.lib.maintainers; [ raskin rob garrison ];
> + platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
> Adding aarch64-linux also requires a change in meta.platforms
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/103783#pullrequestreview-531223152), or unsubscribe (https://github.com/notifications/unsubscribe-auth/ACT5IMYDJZTKKFCHY5SX5XDSQECANANCNFSM4TVNO2HQ).
>
