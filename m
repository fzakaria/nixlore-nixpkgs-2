From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbenv: init at 1.1.2
Date: Fri, 17 Jul 2020 22:09:46 +0000
Message-ID: <89433.rc456694890@nixpkgs.nixlore.dev>
In-Reply-To: <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
References: <89433@nixpkgs.nixlore.dev> <89433.patch.5d1f37f65d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89433#discussion_r456694890
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/rbenv/default.nix b/pkgs/development/ruby-modules/rbenv/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    description = "Groom your app’s Ruby environment";
> +    longDescription = ''
> +      Use rbenv to pick a Ruby version for your application and guarantee that your development environment matches production.
> +      Put rbenv to work with Bundler for painless Ruby upgrades and bulletproof deployments.
> +    '';
> +    homepage = "https://github.com/rbenv/rbenv";
> +    license = license.mit;
> +    maintainers = with maintainers; [ fzakaria ];

I will be in the maintainers starting with
https://github.com/NixOS/nixpkgs/pull/93365/files#diff-498fa90aaf17420b9719f0b04e1c3d08R9150-R9155
