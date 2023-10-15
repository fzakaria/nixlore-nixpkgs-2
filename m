From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ember-cli: init at 5.3.0
Date: Sun, 15 Oct 2023 01:17:17 +0000
Message-ID: <260990.rc1359695549@nixpkgs.nixlore.dev>
In-Reply-To: <260990.patch.6da9ffc641b7@nixpkgs.nixlore.dev>
References: <260990@nixpkgs.nixlore.dev> <260990.patch.6da9ffc641b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260990#discussion_r1359695549
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/ember-cli/package.nix b/pkgs/by-name/em/ember-cli/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  packageJSON = ./package.json;
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/ember-cli/ember-cli";
> +    description = "The Ember.js command line utility";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ jfvillablanca ];

please set `meta.mainProgram`
