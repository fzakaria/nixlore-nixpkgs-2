From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: init at 0.6.1
Date: Mon, 15 Aug 2022 12:33:42 +0000
Message-ID: <172385.rc945677627@nixpkgs.nixlore.dev>
In-Reply-To: <172385.rc945229663@nixpkgs.nixlore.dev>
References: <172385@nixpkgs.nixlore.dev> <172385.rc945229663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172385#discussion_r945677627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix b/pkgs/applications/version-management/git-and-tools/radicle-cli/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  preCheck = ''
> +    eval $(ssh-agent)
> +  '';
> +
> +  meta = {
> +    description = "Command-line tooling for Radicle, a decentralized code collaboration network";
> +    homepage = "https://radicle.xyz";
> +    license = lib.licenses.gpl3;

If you forget that with the next version upgrade I would do it now. Either way there is no friction.
