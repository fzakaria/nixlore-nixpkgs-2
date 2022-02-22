From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Tue, 22 Feb 2022 16:04:05 +0000
Message-ID: <160782.rc812106304@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r812106304
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "rustdesk";
> +  version = "1.1.8";
> +
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;

For readability, I'd recommand not to use `pname` here but instead just typing it out. That way we also don't unnecessarily depend on `pname`, just a small bit more flexible
