From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: 3.5.1 -> 4.0.2
Date: Mon, 25 Jul 2022 12:45:57 +0000
Message-ID: <181628.rc928842886@nixpkgs.nixlore.dev>
In-Reply-To: <181628.rc928827045@nixpkgs.nixlore.dev>
References: <181628@nixpkgs.nixlore.dev> <181628.rc928827045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181628#discussion_r928842886
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -1,53 +1,90 @@
> [...]
>  
> -  postPatch = ''
> -    substituteInPlace caffeine/inhibitors.py \
> -      --replace 'os.system("xset' 'os.system("${xset}/bin/xset' \
> -      --replace 'os.system("xautolock' 'os.system("${xautolock}/bin/xautolock' \
> -      --replace 'os.system("pgrep' 'os.system("${procps}/bin/pgrep' \
> -      --replace 'os.system("xscreensaver-command' 'os.system("${xscreensaver}/bin/xscreensaver-command'
> -  '';

I did add them in `$PATH` in `gappsWrapperArgs`.
