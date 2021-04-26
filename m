From: "netcrns" <netcrns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] movine: init at 0.11.0
Date: Mon, 26 Apr 2021 16:10:50 +0000
Message-ID: <120754.rc620443782@nixpkgs.nixlore.dev>
In-Reply-To: <120754.rc620438952@nixpkgs.nixlore.dev>
References: <120754@nixpkgs.nixlore.dev> <120754.rc620438952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120754#discussion_r620443782
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/movine/default.nix b/pkgs/development/tools/database/movine/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +      [ Security ]
> +  );
> +
> +  meta = with lib; {
> +    description = ''
> +      A migration manager written in Rust that attempts to be
> +      smart yet minimal
> +    '';

Should I just commit this suggestion with the GitHub-preset message "Update pkgs/development/tools/database/movine/default.nix", or what's the convention here?
