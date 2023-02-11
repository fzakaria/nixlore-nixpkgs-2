From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-your-shell: init at 1.0.1
Date: Sat, 11 Feb 2023 19:37:43 +0000
Message-ID: <215733.rc1103685780@nixpkgs.nixlore.dev>
In-Reply-To: <215733.rc1103436510@nixpkgs.nixlore.dev>
References: <215733@nixpkgs.nixlore.dev> <215733.rc1103436510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215733#discussion_r1103685780
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nix-your-shell/default.nix b/pkgs/shells/nix-your-shell/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  cargoSha256 = "sha256-dEEv0KVTPNB55ZGTsz2VpRHtmagbakd6Z4lmWab4lqw=";
> +
> +  meta = {
> +    description = "A `nix` and `nix-shell` wrapper for shells other than `bash`";
> +    homepage = "https://github.com/MercuryTechnologies/nix-your-shell";
> +    license = [lib.licenses.mit];
> +    maintainers = [lib.maintainers._9999years];

Check the diff. I didn't use the 'commit suggestion' button but I did make the change.
