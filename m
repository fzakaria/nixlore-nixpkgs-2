From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon,nixos/mastodon: init at 3.3.0
Date: Fri, 12 Feb 2021 13:41:17 +0000
Message-ID: <112898.rc575230016@nixpkgs.nixlore.dev>
In-Reply-To: <112898.patch.0640c215635b@nixpkgs.nixlore.dev>
References: <112898@nixpkgs.nixlore.dev> <112898.patch.0640c215635b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112898#discussion_r575230016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/default.nix b/pkgs/servers/mastodon/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    mkdir -p $out
> +    cp -r * $out/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Self-hosted, globally interconnected microblogging software based on ActivityPub";
> +    homepage = "https://joinmastodon.org";
> +    license = licenses.agpl3;

agpl3Plus or agpl3Only?
