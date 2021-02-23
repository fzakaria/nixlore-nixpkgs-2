From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 23 Feb 2021 03:30:29 +0000
Message-ID: <113244.rc580747567@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc577072105@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc577072105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r580747567
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
> @@ -0,0 +1,160 @@
> [...]
> +      # Register your client at meta.example.org/oauth
> +      "hg.sr.ht".oauth-client-id = mkDefault null;
> +      "hg.sr.ht".oauth-client-secret = mkDefault null;
> +      # Path to mercurial repositories on disk
> +      "hg.sr.ht".repos = mkDefault "/var/lib/hg";
> +      # Path to the srht mercurial extension
> +      # (defaults to where the hgsrht code is)
> +      # "hg.sr.ht".srhtext = mkDefault null;

hg support is still alpha
