From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LinuxInotify2: add description/license to meta
Date: Tue, 20 Oct 2020 18:45:23 +0000
Message-ID: <101182.rc508760075@nixpkgs.nixlore.dev>
In-Reply-To: <101182.rc508755622@nixpkgs.nixlore.dev>
References: <101182@nixpkgs.nixlore.dev> <101182.rc508755622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101182#discussion_r508760075
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11014,8 +11014,10 @@ let
>      };
>      propagatedBuildInputs = [ commonsense ];
>  
> -    meta = with stdenv.lib; {
> -      platforms = platforms.linux;
> +    meta = {
> +      description = "Scalable directory/file change notification for Perl on Linux";
> +      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];

For MLEHMANN's modules he usually just says this under https://metacpan.org/source/MLEHMANN/Linux-Inotify2-2.2/COPYING

```
This module is licensed under the same terms as perl itself.
```

Similar with https://metacpan.org/release/AnyEvent ; I believe only Coro and EV have some exceptions.
