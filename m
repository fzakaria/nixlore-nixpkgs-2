From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 16 Mar 2022 07:45:33 +0000
Message-ID: <164372.rc827709047@nixpkgs.nixlore.dev>
In-Reply-To: <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.patch.34d0b8601c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r827709047
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  vendorSha256 = null;
> +
> +  proxyVendor = true;
> +
> +  meta = with lib; {
> +    description =

Minor style nitpick:
> Don’t include a period at the end. Don’t include newline characters. Capitalise the first character. For brevity, don’t repeat the name of package — just describe what it does.


https://nixos.org/manual/nixpkgs/stable/#var-meta-description
