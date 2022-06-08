From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 08 Jun 2022 18:30:39 +0000
Message-ID: <162484.rc892729129@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc884259016@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc884259016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r892729129
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      '';
> +
> +    in
> +    {
> +      # This is keter, which loads our app on deploy, and checks if it is healthy
> +      # be very careful putting anything in here that changes,
> +      # any change to the systemd unit can cause brief windows of downtime
> +      # because nixos has to restart the unit.

Yes.. you'd say so...
this was an internal comment disgurgaging against merging an upgraded nixpkgs and large migrations in a single deploy cycle.
I deleted it.
