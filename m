From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Thu, 11 Feb 2021 08:33:11 +0000
Message-ID: <109561.rc574320706@nixpkgs.nixlore.dev>
In-Reply-To: <109561.rc574272907@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.rc574272907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r574320706
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-dendrite.nix b/nixos/modules/services/misc/matrix-dendrite.nix
> @@ -0,0 +1,208 @@
> [...]
> +          <programlisting>
> +            # content of the environment file
> +            REGISTRATION_SHARED_SECRET=verysecretpassword
> +          </programlisting>
> +          Note that this file needs to be available on the host on which
> +          <literal>dendrite</literal> is running.
> +      '';
> +    };

Addressed as of the latest commit, it now matches mutter
