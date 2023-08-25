From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Fri, 25 Aug 2023 14:45:09 +0000
Message-ID: <245844.rc1305759444@nixpkgs.nixlore.dev>
In-Reply-To: <245844.rc1304456788@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.rc1304456788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1305759444
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/dj-on-github/hexbinhex";
> +    description = ''Six utility programs to convert between hex, binary, ascii-binary
> +      and the oddball NIST format for 90B testing.'';
> +    license = lib.licenses.gpl2Only;
> +    platforms = lib.platforms.linux;

Compilation to darwin does work now (see https://github.com/NixOS/nixpkgs/pull/245844/checks?check_run_id=16210004145 and https://github.com/NixOS/nixpkgs/pull/245844/checks?check_run_id=16210099613). Also crosscompilation to freebsd and netbsd worked for me locally.
