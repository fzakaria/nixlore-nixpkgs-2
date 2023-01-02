From: "mattmelling" <mattmelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gridtracker: init at 1.22.1226
Date: Mon, 02 Jan 2023 19:03:01 +0000
Message-ID: <205172.rc1060164353@nixpkgs.nixlore.dev>
In-Reply-To: <205172.rc1060117742@nixpkgs.nixlore.dev>
References: <205172@nixpkgs.nixlore.dev> <205172.rc1060117742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205172#discussion_r1060164353
X-GitHub-Login: mattmelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/gridtracker/default.nix b/pkgs/applications/radio/gridtracker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "An amateur radio companion to WSJT-X or JTDX";
> +    longDescription = ''
> +      GridTracker listens to traffic from WSJT-X/JTDX, displays it on a map,
> +      and has a sophisticated alerting and filtering system for finding and
> +      working interesting stations. It also will upload QSO records to multiple
> +      logging frameworks including Logbook of the World.
> +    '';
> +    homepage = "http://js8call.com/";

Oops, no prizes for guessing what I was hacking on before this then :facepalm:
