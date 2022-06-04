From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limitcpu: init at 2.7
Date: Sat, 04 Jun 2022 12:42:28 +0000
Message-ID: <176139.rc889526349@nixpkgs.nixlore.dev>
In-Reply-To: <176139.rc889248335@nixpkgs.nixlore.dev>
References: <176139@nixpkgs.nixlore.dev> <176139.rc889248335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176139#discussion_r889526349
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cpulimit/default.nix b/pkgs/tools/misc/cpulimit/default.nix
> @@ -1,26 +1,27 @@
> [...]
>  
>    meta = with lib; {
>      homepage = "http://limitcpu.sourceforge.net/";
>      description = "A tool to throttle the CPU usage of programs";
> -    platforms = with platforms; linux ++ freebsd;
> +    platforms = with platforms; linux ++ freebsd ++ darwin;
>      license = licenses.gpl2;
>      maintainers = [maintainers.rycee];

Yes, in a separate commit titled `maintainers: add <attribute name>`
