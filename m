From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coursier: Add update script
Date: Fri, 06 Nov 2020 18:05:48 +0000
Message-ID: <102982.rc518917795@nixpkgs.nixlore.dev>
In-Reply-To: <102982.rc518486423@nixpkgs.nixlore.dev>
References: <102982@nixpkgs.nixlore.dev> <102982.rc518486423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102982#discussion_r518917795
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
> @@ -1,18 +1,25 @@
> [...]
>    pname = "coursier";
> -  version = "2.0.6";
>  
>    src = fetchurl {
> -    url = "https://github.com/coursier/coursier/releases/download/v${version}/coursier";
> -    sha256 = "0zg07bi44a5p0zfc77i1vmjz9rwzxzf6p0xsybsv3n1saq884wij";
> +    url =
> +      "https://github.com/coursier/coursier/releases/download/v${version}/coursier";

That this line break does not really add anything in keeping the line shorter. Also a line length of 80 is really outdated and only uses 1/5 of most monitors.
