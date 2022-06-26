From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] tachidesk: init at 0.6.6
Date: Sun, 26 Jun 2022 11:58:54 +0000
Message-ID: <179114.rc906803286@nixpkgs.nixlore.dev>
In-Reply-To: <179114.r1019413432@nixpkgs.nixlore.dev>
References: <179114@nixpkgs.nixlore.dev> <179114.r1019413432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179114#discussion_r906803286
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tachidesk/default.nix b/pkgs/servers/tachidesk/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +            exec $jre/bin/java -Dsuwayomi.tachidesk.config.server.rootDir="\$1" -jar $src
> +    fi
> +    EOF
> +    chmod +x $out/bin/tachidesk
> +  '';
> +
> +  meta = with lib; {
> +    description = "tachidesk let's you run tachiyomi on the web.";

`description`
- never refers the package
- starts with capital letter 
- ends without period (or any punctuation)
