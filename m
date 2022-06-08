From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 08 Jun 2022 19:02:53 +0000
Message-ID: <162484.rc892758985@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc884257818@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc884257818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r892758985
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/bundle.nix b/nixos/modules/services/web-servers/keter/bundle.nix
> @@ -0,0 +1,41 @@
> [...]
> +, stdenv
> +, ...
> +}:
> +
> +let
> +  str.stanzas = [{
> +    # we just use nix as an absolute path so we're not bundling any binaries
> +    type = "webapp";

I changed the description like you suggested.
Not sure what you're getting at with loadbalancing. we don't need that, a single vm will be able to serve the entire reinsurance market.
