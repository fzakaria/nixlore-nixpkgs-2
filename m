From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] soldat-unstable: init at unstable-2020-11-26; gamenetworkingsockets: init at 1.2.0
Date: Tue, 05 Jan 2021 13:52:48 +0000
Message-ID: <108436.rc551944314@nixpkgs.nixlore.dev>
In-Reply-To: <108436.patch.6440b8df9101@nixpkgs.nixlore.dev>
References: <108436@nixpkgs.nixlore.dev> <108436.patch.6440b8df9101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108436#discussion_r551944314
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/soldat-unstable/default.nix b/pkgs/games/soldat-unstable/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +      wrapProgram "$p" \
> +        --run "mkdir -p \"$configDir\"" \
> +        --add-flags "-fs_portable 0" \
> +        --add-flags "-fs_userpath \"$configDir\"" \
> +        --add-flags "-fs_basepath \"${base}/share/soldat\""
> +    done
> +  '';

What’s the default paths soldat uses?
