From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Wed, 03 Nov 2021 14:38:11 +0000
Message-ID: <144455.rc742007075@nixpkgs.nixlore.dev>
In-Reply-To: <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev> <144455.patch.3abe0af96b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#discussion_r742007075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/twingate/default.nix b/pkgs/applications/networking/twingate/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +  meta = with lib; {
> +    description = "Twingate Client";
> +    homepage = "https://twingate.com";
> +    license = licenses.unfree;
> +    maintainers = [ {
> +        name = "Anton Shkurenko";
> +        email = "support@twingate.com";
> +    } ];

Please put this into a separate commit with the message ``maintainers: add NAME`` and sort it alphabetically.
