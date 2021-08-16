From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidel: 0.9.6 -> 0.9.8, refactor
Date: Mon, 16 Aug 2021 10:41:44 +0000
Message-ID: <134267.rc689426103@nixpkgs.nixlore.dev>
In-Reply-To: <134267.patch.46dfe60304a1@nixpkgs.nixlore.dev>
References: <134267@nixpkgs.nixlore.dev> <134267.patch.46dfe60304a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134267#discussion_r689426103
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xidel/default.nix b/pkgs/tools/text/xidel/default.nix
> @@ -1,48 +1,91 @@
> [...]
>  
>    meta = with lib; {
> -    description = "Command line tool to download and extract data from html/xml pages";
> -    homepage = "http://videlibri.sourceforge.net/xidel.html";
> -    # source contains no license info (AFAICS), but sourceforge says GPLv2
> -    license = licenses.gpl2;
> -    # more platforms will be supported when we switch to source build
> +    description = "Command line tool to download and extract data from HTML/XML pages as well as JSON APIs.";

Description should not end with dot.
