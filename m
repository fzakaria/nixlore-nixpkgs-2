From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 20 Jul 2022 14:06:19 +0000
Message-ID: <162484.rc925652086@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892821167@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892821167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r925652086
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/bundle.nix b/nixos/modules/services/web-servers/keter/bundle.nix
> @@ -0,0 +1,41 @@
> +/* This makes a keter bundle as described on the github page:
> +  https://github.com/snoyberg/keter#bundling-your-app-for-keter
> +
> +  Note that we're not actually putting in the app into the bundle,
> +  we already can use the nix store for copying, so we just
> +  symlink to the app.

It's the configuration file being generated, I moved the comment into the stanzas
